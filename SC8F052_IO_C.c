#include <sc.h>



// ================= 引脚定义 =================

#define KEY_INPUT   RB2

#define HOT  RA4



// ================= 状态定义 =================

#define STATE_OFF  0

#define STATE_160  1

#define STATE_180  2

#define STATE_200  3



// ================= 全局变量 =================

volatile unsigned char sys_state = STATE_OFF; 

volatile unsigned char key_event = 0;   // 0:无, 1:短按, 2:长按

volatile unsigned char disp_b = 10, disp_s = 11, disp_g = 11; // 显示缓存



// 查理复用引脚映射 [高, 低]

// 1:RA1, 2:RA0, 3:RB0, 4:RB1, 5:RA2, 6:RB4

const unsigned char Pin_Map[3][7][2] = {

    { {2,3}, {2,4}, {5,2}, {2,6}, {2,5}, {3,2}, {4,2} }, // 百位
    { {5,4}, {3,5}, {4,5}, {3,4}, {6,3}, {4,3}, {5,3} }, // 十位
    { {1,6}, {3,6}, {5,6}, {6,4}, {4,6}, {6,5}, {1,5} }  // 个位

};

const unsigned char Seg_Code_Ext[] = {
    0b00111111, 0b00000110, 0b01011011, 0b01001111, 0b01100110, // 0-4
    0b01101101, 0b01111101, 0b00000111, 0b01111111, 0b01101111, // 5-9
    0b00111111, 0b01110001                                      // 10:O, 11:F

};



// ================= 函数声明 =================

void System_Init(void);

void Drive_Single_Segment(const unsigned char pair[2]);

void Update_System_Logic(void);



// ================= 主函数 =================

void main(void) {

    System_Init();

    

    while(1) {

        asm("clrwdt");

        Update_System_Logic(); // 只处理逻辑，不处理硬件IO

    }

}



// ================= 逻辑处理 (放在主循环) =================
void Update_System_Logic(void) {
    if (key_event == 0) {
        // 即使没有按键事件，我们也确保 HOT 引脚状态与当前系统状态同步
        // 防止出现逻辑状态和硬件输出不一致的情况
    } else {
        if (key_event == 2) {      // 长按关机
            sys_state = STATE_OFF;
        } 
        else if (key_event == 1) { // 短按切换
            if (sys_state == STATE_OFF) sys_state = STATE_160;
            else if (sys_state == STATE_160) sys_state = STATE_180;
            else if (sys_state == STATE_180) sys_state = STATE_200;
            else sys_state = STATE_160;
        }
        key_event = 0; // 清除事件
    }

    // 更新显示数值 及 HOT 引脚输出控制
    switch(sys_state) {
        case STATE_OFF: 
            disp_b = 10; disp_s = 11; disp_g = 11; 
            HOT = 0; // OFF状态输出低电平
            break;
            
        case STATE_160: 
            disp_b = 1;  disp_s = 6;  disp_g = 0;  
            HOT = 1; // 160状态输出高电平
            break;
            
        case STATE_180: 
            disp_b = 1;  disp_s = 8;  disp_g = 0;  
            HOT = 1; // 180状态输出高电平
            break;
            
        case STATE_200: 
            disp_b = 2;  disp_s = 0;  disp_g = 0;  
            HOT = 1; // 200状态输出高电平
            break;
    }
}



// ================= 硬件驱动 (被中断调用) =================

void Drive_Single_Segment(const unsigned char pair[2]) {

    // 强制消隐：所有引脚设为输入高阻

    TRISA |= 0b00000111; 

    TRISB |= 0b00010111; 



    unsigned char h = pair[0];

    unsigned char l = pair[1];

    if (h == 0 || l == 0) return;



    // 设置高电平引脚

    switch(h) {

        case 1: TRISA &= ~(1<<1); RA1 = 1; break;

        case 2: TRISA &= ~(1<<0); RA0 = 1; break;

        case 3: TRISB &= ~(1<<0); RB0 = 1; break;

        case 4: TRISB &= ~(1<<1); RB1 = 1; break;

        case 5: TRISA &= ~(1<<2); RA2 = 1; break;

        case 6: TRISB &= ~(1<<4); RB4 = 1; break;

    }

    // 设置低电平引脚

    switch(l) {

        case 1: TRISA &= ~(1<<1); RA1 = 0; break;

        case 2: TRISA &= ~(1<<0); RA0 = 0; break;

        case 3: TRISB &= ~(1<<0); RB0 = 0; break;

        case 4: TRISB &= ~(1<<1); RB1 = 0; break;

        case 5: TRISA &= ~(1<<2); RA2 = 0; break;

        case 6: TRISB &= ~(1<<4); RB4 = 0; break;

    }

}
// ================= 定时器中断 (250us) =================
void interrupt Timer_Isr() {
    if (TMR2IF) {
        TMR2IF = 0;

        // --- 1. 数码管刷新逻辑 ---
        static unsigned char dig = 0;
        static unsigned char seg = 0;
        unsigned char current_val;

        // 【优化】在切换下一段之前，先强制所有驱动引脚进入高阻态，防止残留电流
        TRISA |= 0b00000111;  
        TRISB |= 0b00010111; 

        if (dig == 0) current_val = disp_b;
        else if (dig == 1) current_val = disp_s;
        else current_val = disp_g;

        if(Seg_Code_Ext[current_val] & (1 << seg)) {
            Drive_Single_Segment(Pin_Map[dig][seg]);
        }

        if(++seg >= 7) { 
            seg = 0; 
            if(++dig >= 3) dig = 0; 
        }

        // --- 2. 按键扫描逻辑 (计数值翻倍以维持时间间隔) ---
        static unsigned char k_state = 0;
        static unsigned int k_timer = 0;
        unsigned char k_current = KEY_INPUT;

        switch (k_state) {
            case 0: 
                if (k_current == 0) { k_timer = 0; k_state = 1; }
                break;
            case 1: // 消抖改为 80 (250us * 80 = 20ms)
                if (k_current == 0) {
                    if (++k_timer >= 80) { k_timer = 0; k_state = 2; }
                } else k_state = 0;
                break;
            case 2: 
                if (k_current == 0) {
                    if (++k_timer >= 4000) { // 250us * 4000 = 1秒 (长按判定)
                        key_event = 2; 
                        k_state = 3;
                    }
                } else {
                    key_event = 1; // 短按
                    k_timer = 0;
                    k_state = 4;
                }
                break;
            case 3: 
                if (k_current == 1) { k_timer = 0; k_state = 4; }
                break;
            case 4: 
                if (k_current == 1) {
                    if (++k_timer >= 80) k_state = 0;
                } else k_timer = 0;
                break;
        }
    }
}
void System_Init(void) {
    OSCCON = 0x72;      // 16MHz
    
    // 定时器2配置
    PR2 = 61;           
    T2CON = 0b00000110; // 预分频 1:16, 开启 Timer2
    TMR2IE = 1;
    
    // IO初始化
    PORTA = 0x00;
    PORTB = 0x00;
    
    // TRISA设置：
    // RA0, RA1, RA2 是查理复用驱动口（初始高阻/输入）
    // RA4 是 HOT 输出口，必须设为 0 (输出)
    TRISA = 0b00000111; 
    TRISA &= ~(1 << 4); // 确保 RA4 对应位为 0，配置为输出
    
    TRISB = 0b00010111; // RB2输入
    
    // 开启上拉
    OPTION_REG &= ~(1<<7); 
    WPUB |= (1<<2);  

    INTCON = 0xC0;      // 开启总中断
}