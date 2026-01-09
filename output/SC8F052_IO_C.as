opt subtitle "Microchip Technology Omniscient Code Generator v1.45 (PRO mode) build 201711160504"

opt pagewidth 120

	opt pm

	processor	SC8F054
opt include "D:\wxchat\xwechat_files\wxid_y9zv78kbsb4x22_9c1d\msg\file\2025-12\SCMCU_IDE_V2.00.16\data\include\sc8f054.cgen.inc"
clrc	macro
	bcf	3,0
	endm
clrz	macro
	bcf	3,2
	endm
setc	macro
	bsf	3,0
	endm
setz	macro
	bsf	3,2
	endm
skipc	macro
	btfss	3,0
	endm
skipz	macro
	btfss	3,2
	endm
skipnc	macro
	btfsc	3,0
	endm
skipnz	macro
	btfsc	3,2
	endm
	FNCALL	_main,_System_Init
	FNCALL	_main,_Update_System_Logic
	FNROOT	_main
	FNCALL	_Timer_Isr,_Drive_Single_Segment
	FNCALL	_Timer_Isr,___bmul
	FNCALL	intlevel1,_Timer_Isr
	global	intlevel1
	FNROOT	intlevel1
	global	_disp_g
	global	_disp_s
	global	_disp_b
psect	idataBANK0,class=CODE,space=0,delta=2,noexec
global __pidataBANK0
__pidataBANK0:
	file	"C:\Users\17612\Desktop\»ù´¡¾í·¢°ô\»ù´¡¾í·¢°ô\SC8F052_IO_C.c"
	line	31

;initializer for _disp_g
	retlw	0Bh

;initializer for _disp_s
	retlw	0Bh

;initializer for _disp_b
	retlw	0Ah
	global	_Seg_Code_Ext
psect	strings,class=STRING,delta=2,noexec
global __pstrings
__pstrings:
stringtab:
	global    __stringtab
__stringtab:
;	String table - string pointers are 1 byte each
stringcode:stringdir:
movlw high(stringdir)
movwf pclath
movf fsr,w
incf fsr
	addwf pc
	global __stringbase
__stringbase:
	retlw	0
psect	strings
	global    __end_of__stringtab
__end_of__stringtab:
	file	"C:\Users\17612\Desktop\»ù´¡¾í·¢°ô\»ù´¡¾í·¢°ô\SC8F052_IO_C.c"
	line	47
_Seg_Code_Ext:
	retlw	03Fh
	retlw	06h
	retlw	05Bh
	retlw	04Fh
	retlw	066h
	retlw	06Dh
	retlw	07Dh
	retlw	07h
	retlw	07Fh
	retlw	06Fh
	retlw	03Fh
	retlw	071h
	global __end_of_Seg_Code_Ext
__end_of_Seg_Code_Ext:
	global	_Pin_Map
psect	strings
	file	"C:\Users\17612\Desktop\»ù´¡¾í·¢°ô\»ù´¡¾í·¢°ô\SC8F052_IO_C.c"
	line	39
_Pin_Map:
	retlw	02h
	retlw	03h
	retlw	02h
	retlw	04h
	retlw	05h
	retlw	02h
	retlw	02h
	retlw	06h
	retlw	02h
	retlw	05h
	retlw	03h
	retlw	02h
	retlw	04h
	retlw	02h
	retlw	05h
	retlw	04h
	retlw	03h
	retlw	05h
	retlw	04h
	retlw	05h
	retlw	03h
	retlw	04h
	retlw	06h
	retlw	03h
	retlw	04h
	retlw	03h
	retlw	05h
	retlw	03h
	retlw	01h
	retlw	06h
	retlw	03h
	retlw	06h
	retlw	05h
	retlw	06h
	retlw	06h
	retlw	04h
	retlw	04h
	retlw	06h
	retlw	06h
	retlw	05h
	retlw	01h
	retlw	05h
	global __end_of_Pin_Map
__end_of_Pin_Map:
	global	_Seg_Code_Ext
	global	_Pin_Map
	global	Timer_Isr@dig
	global	_key_event
	global	_sys_state
	global	Timer_Isr@k_timer
	global	Timer_Isr@k_state
	global	Timer_Isr@seg
	global	_OSCCON
_OSCCON	set	20
	global	_T2CON
_T2CON	set	19
	global	_PR2
_PR2	set	17
	global	_INTCON
_INTCON	set	11
	global	_WPUB
_WPUB	set	8
	global	_PORTB
_PORTB	set	6
	global	_TRISB
_TRISB	set	5
	global	_OPTION_REG
_OPTION_REG	set	1
	global	_TMR2IE
_TMR2IE	set	113
	global	_TMR2IF
_TMR2IF	set	105
	global	_RB0
_RB0	set	48
	global	_RB1
_RB1	set	49
	global	_RB2
_RB2	set	50
	global	_RB4
_RB4	set	52
	global	_PORTA
_PORTA	set	134
	global	_TRISA
_TRISA	set	133
	global	_RA0
_RA0	set	1072
	global	_RA1
_RA1	set	1073
	global	_RA2
_RA2	set	1074
	global	_RA4
_RA4	set	1076
; #config settings
	file	"SC8F052_IO_C.as"
	line	#
psect cinit,class=CODE,delta=2
global start_initialization
start_initialization:

global __initialization
__initialization:
psect	bssCOMMON,class=COMMON,space=1,noexec
global __pbssCOMMON
__pbssCOMMON:
Timer_Isr@dig:
       ds      1

_key_event:
       ds      1

_sys_state:
       ds      1

psect	bssBANK0,class=BANK0,space=1,noexec
global __pbssBANK0
__pbssBANK0:
Timer_Isr@k_timer:
       ds      2

Timer_Isr@k_state:
       ds      1

Timer_Isr@seg:
       ds      1

psect	dataBANK0,class=BANK0,space=1,noexec
global __pdataBANK0
__pdataBANK0:
	file	"C:\Users\17612\Desktop\»ù´¡¾í·¢°ô\»ù´¡¾í·¢°ô\SC8F052_IO_C.c"
	line	31
_disp_g:
       ds      1

psect	dataBANK0
	file	"C:\Users\17612\Desktop\»ù´¡¾í·¢°ô\»ù´¡¾í·¢°ô\SC8F052_IO_C.c"
	line	31
_disp_s:
       ds      1

psect	dataBANK0
	file	"C:\Users\17612\Desktop\»ù´¡¾í·¢°ô\»ù´¡¾í·¢°ô\SC8F052_IO_C.c"
	line	31
_disp_b:
       ds      1

	file	"SC8F052_IO_C.as"
	line	#
; Initialize objects allocated to BANK0
	global __pidataBANK0
psect cinit,class=CODE,delta=2,merge=1
	fcall	__pidataBANK0+0		;fetch initializer
	movwf	__pdataBANK0+0&07fh		
	fcall	__pidataBANK0+1		;fetch initializer
	movwf	__pdataBANK0+1&07fh		
	fcall	__pidataBANK0+2		;fetch initializer
	movwf	__pdataBANK0+2&07fh		
	line	#
; Clear objects allocated to BANK0
psect cinit,class=CODE,delta=2,merge=1
	clrf	((__pbssBANK0)+0)&07Fh
	clrf	((__pbssBANK0)+1)&07Fh
	clrf	((__pbssBANK0)+2)&07Fh
	clrf	((__pbssBANK0)+3)&07Fh
; Clear objects allocated to COMMON
psect cinit,class=CODE,delta=2,merge=1
	clrf	((__pbssCOMMON)+0)&07Fh
	clrf	((__pbssCOMMON)+1)&07Fh
	clrf	((__pbssCOMMON)+2)&07Fh
psect cinit,class=CODE,delta=2,merge=1
global end_of_initialization,__end_of__initialization

;End of C runtime variable initialization code

end_of_initialization:
__end_of__initialization:
clrf status
ljmp _main	;jump to C main() function
psect	cstackCOMMON,class=COMMON,space=1,noexec
global __pcstackCOMMON
__pcstackCOMMON:
?_System_Init:	; 1 bytes @ 0x0
?_Update_System_Logic:	; 1 bytes @ 0x0
?_main:	; 1 bytes @ 0x0
?_Drive_Single_Segment:	; 1 bytes @ 0x0
??_Drive_Single_Segment:	; 1 bytes @ 0x0
?_Timer_Isr:	; 1 bytes @ 0x0
?___bmul:	; 1 bytes @ 0x0
	global	Drive_Single_Segment@h
Drive_Single_Segment@h:	; 1 bytes @ 0x0
	global	___bmul@multiplicand
___bmul@multiplicand:	; 1 bytes @ 0x0
	ds	1
??___bmul:	; 1 bytes @ 0x1
	global	Drive_Single_Segment@l
Drive_Single_Segment@l:	; 1 bytes @ 0x1
	global	___bmul@product
___bmul@product:	; 1 bytes @ 0x1
	ds	1
	global	Drive_Single_Segment@pair
Drive_Single_Segment@pair:	; 1 bytes @ 0x2
	global	___bmul@multiplier
___bmul@multiplier:	; 1 bytes @ 0x2
	ds	1
??_Timer_Isr:	; 1 bytes @ 0x3
	ds	6
	global	Timer_Isr@current_val
Timer_Isr@current_val:	; 1 bytes @ 0x9
	ds	1
	global	Timer_Isr@k_current
Timer_Isr@k_current:	; 1 bytes @ 0xA
	ds	1
psect	cstackBANK0,class=BANK0,space=1,noexec
global __pcstackBANK0
__pcstackBANK0:
??_System_Init:	; 1 bytes @ 0x0
??_Update_System_Logic:	; 1 bytes @ 0x0
??_main:	; 1 bytes @ 0x0
;!
;!Data Sizes:
;!    Strings     0
;!    Constant    54
;!    Data        3
;!    BSS         7
;!    Persistent  0
;!    Stack       0
;!
;!Auto Spaces:
;!    Space          Size  Autos    Used
;!    COMMON           14     11      14
;!    BANK0            80      0       7
;!    BANK1            80      0       0

;!
;!Pointer List with Targets:
;!
;!    Drive_Single_Segment@pair	PTR const unsigned char  size(1) Largest target is 42
;!		 -> Pin_Map(CODE[42]), 
;!


;!
;!Critical Paths under _main in COMMON
;!
;!    None.
;!
;!Critical Paths under _Timer_Isr in COMMON
;!
;!    _Timer_Isr->_Drive_Single_Segment
;!    _Timer_Isr->___bmul
;!
;!Critical Paths under _main in BANK0
;!
;!    None.
;!
;!Critical Paths under _Timer_Isr in BANK0
;!
;!    None.
;!
;!Critical Paths under _main in BANK1
;!
;!    None.
;!
;!Critical Paths under _Timer_Isr in BANK1
;!
;!    None.

;;
;;Main: autosize = 0, tempsize = 0, incstack = 0, save=0
;;

;!
;!Call Graph Tables:
;!
;! ---------------------------------------------------------------------------------
;! (Depth) Function   	        Calls       Base Space   Used Autos Params    Refs
;! ---------------------------------------------------------------------------------
;! (0) _main                                                 0     0      0       0
;!                        _System_Init
;!                _Update_System_Logic
;! ---------------------------------------------------------------------------------
;! (1) _Update_System_Logic                                  0     0      0       0
;! ---------------------------------------------------------------------------------
;! (1) _System_Init                                          0     0      0       0
;! ---------------------------------------------------------------------------------
;! Estimated maximum stack depth 1
;! ---------------------------------------------------------------------------------
;! (Depth) Function   	        Calls       Base Space   Used Autos Params    Refs
;! ---------------------------------------------------------------------------------
;! (2) _Timer_Isr                                            8     8      0     415
;!                                              3 COMMON     8     8      0
;!               _Drive_Single_Segment
;!                             ___bmul
;! ---------------------------------------------------------------------------------
;! (3) ___bmul                                               3     2      1     118
;!                                              0 COMMON     3     2      1
;! ---------------------------------------------------------------------------------
;! (4) _Drive_Single_Segment                                 3     3      0     161
;!                                              0 COMMON     3     3      0
;! ---------------------------------------------------------------------------------
;! Estimated maximum stack depth 4
;! ---------------------------------------------------------------------------------
;!
;! Call Graph Graphs:
;!
;! _main (ROOT)
;!   _System_Init
;!   _Update_System_Logic
;!
;! _Timer_Isr (ROOT)
;!   _Drive_Single_Segment
;!   ___bmul
;!

;! Address spaces:

;!Name               Size   Autos  Total    Cost      Usage
;!BANK1               50      0       0       6        0.0%
;!BITBANK1            50      0       0       5        0.0%
;!SFR1                 0      0       0       2        0.0%
;!BITSFR1              0      0       0       2        0.0%
;!BANK0               50      0       7       4        8.8%
;!BITBANK0            50      0       0       3        0.0%
;!SFR0                 0      0       0       1        0.0%
;!BITSFR0              0      0       0       1        0.0%
;!COMMON               E      B       E       1      100.0%
;!BITCOMMON            E      0       0       0        0.0%
;!CODE                 0      0       0       0        0.0%
;!DATA                 0      0      15       8        0.0%
;!ABS                  0      0      15       7        0.0%
;!NULL                 0      0       0       0        0.0%
;!STACK                0      0       0       2        0.0%

	global	_main

;; *************** function _main *****************
;; Defined at:
;;		line 68 in file "C:\Users\17612\Desktop\»ù´¡¾í·¢°ô\»ù´¡¾í·¢°ô\SC8F052_IO_C.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : B00/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       0       0
;;      Temps:          0       0       0
;;      Totals:         0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels required when called:    4
;; This function calls:
;;		_System_Init
;;		_Update_System_Logic
;; This function is called by:
;;		Startup code after reset
;; This function uses a non-reentrant model
;;
psect	maintext,global,class=CODE,delta=2,split=1,group=0
	file	"C:\Users\17612\Desktop\»ù´¡¾í·¢°ô\»ù´¡¾í·¢°ô\SC8F052_IO_C.c"
	line	68
global __pmaintext
__pmaintext:	;psect for function _main
psect	maintext
	file	"C:\Users\17612\Desktop\»ù´¡¾í·¢°ô\»ù´¡¾í·¢°ô\SC8F052_IO_C.c"
	line	68
	global	__size_of_main
	__size_of_main	equ	__end_of_main-_main
	
_main:	
;incstack = 0
	opt	stack 4
; Regs used in _main: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	70
	
l1408:	
;SC8F052_IO_C.c: 70: System_Init();
	fcall	_System_Init
	line	74
;SC8F052_IO_C.c: 74: while(1) {
	
l555:	
	line	76
# 76 "C:\Users\17612\Desktop\»ù´¡¾í·¢°ô\»ù´¡¾í·¢°ô\SC8F052_IO_C.c"
clrwdt ;# 
psect	maintext
	line	78
	
l1410:	
;SC8F052_IO_C.c: 78: Update_System_Logic();
	fcall	_Update_System_Logic
	goto	l555
	global	start
	ljmp	start
	opt stack 0
	line	82
GLOBAL	__end_of_main
	__end_of_main:
	signat	_main,89
	global	_Update_System_Logic

;; *************** function _Update_System_Logic *****************
;; Defined at:
;;		line 87 in file "C:\Users\17612\Desktop\»ù´¡¾í·¢°ô\»ù´¡¾í·¢°ô\SC8F052_IO_C.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       0       0
;;      Temps:          0       0       0
;;      Totals:         0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text1,local,class=CODE,delta=2,merge=1,group=0
	line	87
global __ptext1
__ptext1:	;psect for function _Update_System_Logic
psect	text1
	file	"C:\Users\17612\Desktop\»ù´¡¾í·¢°ô\»ù´¡¾í·¢°ô\SC8F052_IO_C.c"
	line	87
	global	__size_of_Update_System_Logic
	__size_of_Update_System_Logic	equ	__end_of_Update_System_Logic-_Update_System_Logic
	
_Update_System_Logic:	
;incstack = 0
	opt	stack 4
; Regs used in _Update_System_Logic: [wreg-fsr0h+status,2+status,0]
	line	88
	
l1310:	
;SC8F052_IO_C.c: 88: if (key_event == 0) {
	movf	((_key_event)),w	;volatile
	btfss	status,2
	goto	u261
	goto	u260
u261:
	goto	l1314
u260:
	goto	l1362
	line	92
	
l1314:	
;SC8F052_IO_C.c: 92: if (key_event == 2) {
		movlw	2
	xorwf	((_key_event)),w	;volatile
	btfss	status,2
	goto	u271
	goto	u270
u271:
	goto	l1318
u270:
	line	93
	
l1316:	
;SC8F052_IO_C.c: 93: sys_state = 0;
	clrf	(_sys_state)	;volatile
	line	94
;SC8F052_IO_C.c: 94: }
	goto	l1334
	line	95
	
l1318:	
;SC8F052_IO_C.c: 95: else if (key_event == 1) {
		decf	((_key_event)),w	;volatile
	btfss	status,2
	goto	u281
	goto	u280
u281:
	goto	l1334
u280:
	line	96
	
l1320:	
;SC8F052_IO_C.c: 96: if (sys_state == 0) sys_state = 1;
	movf	((_sys_state)),w	;volatile
	btfss	status,2
	goto	u291
	goto	u290
u291:
	goto	l1324
u290:
	
l1322:	
	movlw	low(01h)
	movwf	(_sys_state)	;volatile
	goto	l1334
	line	97
	
l1324:	
;SC8F052_IO_C.c: 97: else if (sys_state == 1) sys_state = 2;
		decf	((_sys_state)),w	;volatile
	btfss	status,2
	goto	u301
	goto	u300
u301:
	goto	l1328
u300:
	
l1326:	
	movlw	low(02h)
	movwf	(_sys_state)	;volatile
	goto	l1334
	line	98
	
l1328:	
;SC8F052_IO_C.c: 98: else if (sys_state == 2) sys_state = 3;
		movlw	2
	xorwf	((_sys_state)),w	;volatile
	btfss	status,2
	goto	u311
	goto	u310
u311:
	goto	l1322
u310:
	
l1330:	
	movlw	low(03h)
	movwf	(_sys_state)	;volatile
	line	101
	
l1334:	
;SC8F052_IO_C.c: 100: }
;SC8F052_IO_C.c: 101: key_event = 0;
	clrf	(_key_event)	;volatile
	goto	l1362
	line	107
	
l1336:	
;SC8F052_IO_C.c: 107: disp_b = 10; disp_s = 11; disp_g = 11;
	movlw	low(0Ah)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_disp_b)	;volatile
	movlw	low(0Bh)
	movwf	(_disp_s)	;volatile
	movlw	low(0Bh)
	movwf	(_disp_g)	;volatile
	line	108
	
l1338:	
;SC8F052_IO_C.c: 108: RA4 = 0;
	bsf	status, 5	;RP0=1, select bank1
	bcf	(1076/8)^080h,(1076)&7	;volatile
	line	109
;SC8F052_IO_C.c: 109: break;
	goto	l578
	line	112
	
l1340:	
;SC8F052_IO_C.c: 112: disp_b = 1; disp_s = 6; disp_g = 0;
	movlw	low(01h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_disp_b)	;volatile
	movlw	low(06h)
	movwf	(_disp_s)	;volatile
	
l1342:	
	clrf	(_disp_g)	;volatile
	line	113
	
l1344:	
;SC8F052_IO_C.c: 113: RA4 = 1;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(1076/8)^080h,(1076)&7	;volatile
	line	114
;SC8F052_IO_C.c: 114: break;
	goto	l578
	line	117
	
l1346:	
;SC8F052_IO_C.c: 117: disp_b = 1; disp_s = 8; disp_g = 0;
	movlw	low(01h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_disp_b)	;volatile
	movlw	low(08h)
	movwf	(_disp_s)	;volatile
	goto	l1342
	line	122
	
l1352:	
;SC8F052_IO_C.c: 122: disp_b = 2; disp_s = 0; disp_g = 0;
	movlw	low(02h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_disp_b)	;volatile
	
l1354:	
	clrf	(_disp_s)	;volatile
	goto	l1342
	line	105
	
l1362:	
	movf	(_sys_state),w	;volatile
	; Switch size 1, requested type "space"
; Number of cases is 4, Range of values is 0 to 3
; switch strategies available:
; Name         Instructions Cycles
; direct_byte           10     6 (fixed)
; simple_byte           13     7 (average)
; jumptable            260     6 (fixed)
;	Chosen strategy is direct_byte

	movwf fsr
	movlw	4
	subwf	fsr,w
skipnc
goto l578
movlw high(S1570)
movwf pclath
	movlw low(S1570)
	addwf fsr,w
	movwf pc
psect	swtext1,local,class=CONST,delta=2
global __pswtext1
__pswtext1:
S1570:
	ljmp	l1336
	ljmp	l1340
	ljmp	l1346
	ljmp	l1352
psect	text1

	line	126
	
l578:	
	return
	opt stack 0
GLOBAL	__end_of_Update_System_Logic
	__end_of_Update_System_Logic:
	signat	_Update_System_Logic,89
	global	_System_Init

;; *************** function _System_Init *****************
;; Defined at:
;;		line 251 in file "C:\Users\17612\Desktop\»ù´¡¾í·¢°ô\»ù´¡¾í·¢°ô\SC8F052_IO_C.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : B00/0
;;		On exit  : B00/0
;;		Unchanged: A00/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         0       0       0
;;      Temps:          0       0       0
;;      Totals:         0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text2,local,class=CODE,delta=2,merge=1,group=0
	line	251
global __ptext2
__ptext2:	;psect for function _System_Init
psect	text2
	file	"C:\Users\17612\Desktop\»ù´¡¾í·¢°ô\»ù´¡¾í·¢°ô\SC8F052_IO_C.c"
	line	251
	global	__size_of_System_Init
	__size_of_System_Init	equ	__end_of_System_Init-_System_Init
	
_System_Init:	
;incstack = 0
	opt	stack 4
; Regs used in _System_Init: [wreg+status,2]
	line	252
	
l1296:	
;SC8F052_IO_C.c: 252: OSCCON = 0x72;
	movlw	low(072h)
	movwf	(20)	;volatile
	line	255
;SC8F052_IO_C.c: 255: PR2 = 61;
	movlw	low(03Dh)
	movwf	(17)	;volatile
	line	256
;SC8F052_IO_C.c: 256: T2CON = 0b00000110;
	movlw	low(06h)
	movwf	(19)	;volatile
	line	257
	
l1298:	
;SC8F052_IO_C.c: 257: TMR2IE = 1;
	bsf	(113/8),(113)&7	;volatile
	line	260
	
l1300:	
;SC8F052_IO_C.c: 260: PORTA = 0x00;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(134)^080h	;volatile
	line	261
	
l1302:	
;SC8F052_IO_C.c: 261: PORTB = 0x00;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(6)	;volatile
	line	266
;SC8F052_IO_C.c: 266: TRISA = 0b00000111;
	movlw	low(07h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(133)^080h	;volatile
	line	267
	
l1304:	
;SC8F052_IO_C.c: 267: TRISA &= ~(1 << 4);
	bcf	(133)^080h+(4/8),(4)&7	;volatile
	line	269
;SC8F052_IO_C.c: 269: TRISB = 0b00010111;
	movlw	low(017h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(5)	;volatile
	line	272
	
l1306:	
;SC8F052_IO_C.c: 272: OPTION_REG &= ~(1<<7);
	bcf	(1)+(7/8),(7)&7	;volatile
	line	273
	
l1308:	
;SC8F052_IO_C.c: 273: WPUB |= (1<<2);
	bsf	(8)+(2/8),(2)&7	;volatile
	line	275
;SC8F052_IO_C.c: 275: INTCON = 0xC0;
	movlw	low(0C0h)
	movwf	(11)	;volatile
	line	276
	
l642:	
	return
	opt stack 0
GLOBAL	__end_of_System_Init
	__end_of_System_Init:
	signat	_System_Init,89
	global	_Timer_Isr

;; *************** function _Timer_Isr *****************
;; Defined at:
;;		line 188 in file "C:\Users\17612\Desktop\»ù´¡¾í·¢°ô\»ù´¡¾í·¢°ô\SC8F052_IO_C.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  k_current       1   10[COMMON] unsigned char 
;;  current_val     1    9[COMMON] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 100/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         2       0       0
;;      Temps:          6       0       0
;;      Totals:         8       0       0
;;Total ram usage:        8 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    2
;; This function calls:
;;		_Drive_Single_Segment
;;		___bmul
;; This function is called by:
;;		Interrupt level 1
;; This function uses a non-reentrant model
;;
psect	text3,local,class=CODE,delta=2,merge=1,group=0
	line	188
global __ptext3
__ptext3:	;psect for function _Timer_Isr
psect	text3
	file	"C:\Users\17612\Desktop\»ù´¡¾í·¢°ô\»ù´¡¾í·¢°ô\SC8F052_IO_C.c"
	line	188
	global	__size_of_Timer_Isr
	__size_of_Timer_Isr	equ	__end_of_Timer_Isr-_Timer_Isr
	
_Timer_Isr:	
;incstack = 0
	opt	stack 4
; Regs used in _Timer_Isr: [wreg-fsr0h+status,2+status,0+pclath+cstack]
psect	intentry,class=CODE,delta=2
global __pintentry
__pintentry:
global interrupt_function
interrupt_function:
	global saved_w
	saved_w	set	btemp+0
	movwf	saved_w
	swapf	status,w
	movwf	(??_Timer_Isr+2)
	movf	fsr0,w
	movwf	(??_Timer_Isr+3)
	movf	pclath,w
	movwf	(??_Timer_Isr+4)
	bcf	status, 5	;RP0=0, select bank0
	movf	btemp+1,w
	movwf	(??_Timer_Isr+5)
	ljmp	_Timer_Isr
psect	text3
	line	189
	
i1l1412:	
;SC8F052_IO_C.c: 189: if (TMR2IF) {
	btfss	(105/8),(105)&7	;volatile
	goto	u36_21
	goto	u36_20
u36_21:
	goto	i1l639
u36_20:
	line	190
	
i1l1414:	
;SC8F052_IO_C.c: 190: TMR2IF = 0;
	bcf	(105/8),(105)&7	;volatile
	line	198
	
i1l1416:	
;SC8F052_IO_C.c: 193: static unsigned char dig = 0;
;SC8F052_IO_C.c: 194: static unsigned char seg = 0;
;SC8F052_IO_C.c: 195: unsigned char current_val;
;SC8F052_IO_C.c: 198: TRISA |= 0b00000111;
	movlw	low(07h)
	bsf	status, 5	;RP0=1, select bank1
	iorwf	(133)^080h,f	;volatile
	line	199
;SC8F052_IO_C.c: 199: TRISB |= 0b00010111;
	movlw	low(017h)
	bcf	status, 5	;RP0=0, select bank0
	iorwf	(5),f	;volatile
	line	201
;SC8F052_IO_C.c: 201: if (dig == 0) current_val = disp_b;
	movf	((Timer_Isr@dig)),w
	btfss	status,2
	goto	u37_21
	goto	u37_20
u37_21:
	goto	i1l1420
u37_20:
	
i1l1418:	
	movf	(_disp_b),w	;volatile
	movwf	(Timer_Isr@current_val)
	goto	i1l1426
	line	202
	
i1l1420:	
;SC8F052_IO_C.c: 202: else if (dig == 1) current_val = disp_s;
		decf	((Timer_Isr@dig)),w
	btfss	status,2
	goto	u38_21
	goto	u38_20
u38_21:
	goto	i1l1424
u38_20:
	
i1l1422:	
	movf	(_disp_s),w	;volatile
	movwf	(Timer_Isr@current_val)
	goto	i1l1426
	line	203
	
i1l1424:	
;SC8F052_IO_C.c: 203: else current_val = disp_g;
	movf	(_disp_g),w	;volatile
	movwf	(Timer_Isr@current_val)
	line	205
	
i1l1426:	
;SC8F052_IO_C.c: 205: if(Seg_Code_Ext[current_val] & (1 << seg)) {
	movf	(Timer_Isr@current_val),w
	addlw	low((((_Seg_Code_Ext)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(??_Timer_Isr+0)+0
	movlw	low(01h)
	movwf	(??_Timer_Isr+1)+0
	incf	(Timer_Isr@seg),w
	goto	u39_24
u39_25:
	clrc
	rlf	(??_Timer_Isr+1)+0,f
u39_24:
	addlw	-1
	skipz
	goto	u39_25
	movf	0+(??_Timer_Isr+1)+0,w
	andwf	(??_Timer_Isr+0)+0,w
	btfsc	status,2
	goto	u40_21
	goto	u40_20
u40_21:
	goto	i1l1430
u40_20:
	line	206
	
i1l1428:	
;SC8F052_IO_C.c: 206: Drive_Single_Segment(Pin_Map[dig][seg]);
	movf	(Timer_Isr@seg),w
	movwf	(??_Timer_Isr+0)+0
	clrc
	rlf	(??_Timer_Isr+0)+0,f
	movlw	(low((((_Pin_Map)-__stringbase)|8000h)))&0ffh
	addwf	0+(??_Timer_Isr+0)+0,w
	movwf	(??_Timer_Isr+1)+0
	movlw	low(0Eh)
	movwf	(___bmul@multiplicand)
	movf	(Timer_Isr@dig),w
	fcall	___bmul
	addwf	0+(??_Timer_Isr+1)+0,w
	fcall	_Drive_Single_Segment
	line	209
	
i1l1430:	
;SC8F052_IO_C.c: 207: }
;SC8F052_IO_C.c: 209: if(++seg >= 7) {
	movlw	low(07h)
	bcf	status, 5	;RP0=0, select bank0
	incf	(Timer_Isr@seg),f
	subwf	((Timer_Isr@seg)),w
	skipc
	goto	u41_21
	goto	u41_20
u41_21:
	goto	i1l1438
u41_20:
	line	210
	
i1l1432:	
;SC8F052_IO_C.c: 210: seg = 0;
	clrf	(Timer_Isr@seg)
	line	211
	
i1l1434:	
;SC8F052_IO_C.c: 211: if(++dig >= 3) dig = 0;
	movlw	low(03h)
	incf	(Timer_Isr@dig),f
	subwf	((Timer_Isr@dig)),w
	skipc
	goto	u42_21
	goto	u42_20
u42_21:
	goto	i1l1438
u42_20:
	
i1l1436:	
	clrf	(Timer_Isr@dig)
	line	217
	
i1l1438:	
;SC8F052_IO_C.c: 212: }
;SC8F052_IO_C.c: 215: static unsigned char k_state = 0;
;SC8F052_IO_C.c: 216: static unsigned int k_timer = 0;
;SC8F052_IO_C.c: 217: unsigned char k_current = RB2;
	movlw	0
	btfsc	(50/8),(50)&7	;volatile
	movlw	1
	movwf	(Timer_Isr@k_current)
	line	219
;SC8F052_IO_C.c: 219: switch (k_state) {
	goto	i1l1484
	line	221
	
i1l1440:	
;SC8F052_IO_C.c: 221: if (k_current == 0) { k_timer = 0; k_state = 1; }
	movf	((Timer_Isr@k_current)),w
	btfss	status,2
	goto	u43_21
	goto	u43_20
u43_21:
	goto	i1l639
u43_20:
	
i1l1442:	
	clrf	(Timer_Isr@k_timer)
	clrf	(Timer_Isr@k_timer+1)
	
i1l1444:	
	clrf	(Timer_Isr@k_state)
	incf	(Timer_Isr@k_state),f
	goto	i1l639
	line	224
	
i1l1446:	
;SC8F052_IO_C.c: 224: if (k_current == 0) {
	movf	((Timer_Isr@k_current)),w
	btfss	status,2
	goto	u44_21
	goto	u44_20
u44_21:
	goto	i1l1454
u44_20:
	line	225
	
i1l1448:	
;SC8F052_IO_C.c: 225: if (++k_timer >= 80) { k_timer = 0; k_state = 2; }
	incf	(Timer_Isr@k_timer),f
	skipnz
	incf	(Timer_Isr@k_timer+1),f
	movlw	0
	subwf	((Timer_Isr@k_timer+1)),w
	movlw	050h
	skipnz
	subwf	((Timer_Isr@k_timer)),w
	skipc
	goto	u45_21
	goto	u45_20
u45_21:
	goto	i1l624
u45_20:
	
i1l1450:	
	clrf	(Timer_Isr@k_timer)
	clrf	(Timer_Isr@k_timer+1)
	
i1l1452:	
	movlw	low(02h)
	movwf	(Timer_Isr@k_state)
	goto	i1l639
	line	226
	
i1l1454:	
	clrf	(Timer_Isr@k_state)
	goto	i1l639
	line	229
	
i1l1456:	
;SC8F052_IO_C.c: 229: if (k_current == 0) {
	movf	((Timer_Isr@k_current)),w
	btfss	status,2
	goto	u46_21
	goto	u46_20
u46_21:
	goto	i1l1462
u46_20:
	line	230
	
i1l1458:	
;SC8F052_IO_C.c: 230: if (++k_timer >= 4000) {
	incf	(Timer_Isr@k_timer),f
	skipnz
	incf	(Timer_Isr@k_timer+1),f
	movlw	0Fh
	subwf	((Timer_Isr@k_timer+1)),w
	movlw	0A0h
	skipnz
	subwf	((Timer_Isr@k_timer)),w
	skipc
	goto	u47_21
	goto	u47_20
u47_21:
	goto	i1l624
u47_20:
	line	231
	
i1l1460:	
;SC8F052_IO_C.c: 231: key_event = 2;
	movlw	low(02h)
	movwf	(_key_event)	;volatile
	line	232
;SC8F052_IO_C.c: 232: k_state = 3;
	movlw	low(03h)
	movwf	(Timer_Isr@k_state)
	goto	i1l639
	line	235
	
i1l1462:	
;SC8F052_IO_C.c: 235: key_event = 1;
	movlw	low(01h)
	movwf	(_key_event)	;volatile
	line	236
	
i1l1464:	
;SC8F052_IO_C.c: 236: k_timer = 0;
	clrf	(Timer_Isr@k_timer)
	clrf	(Timer_Isr@k_timer+1)
	line	237
	
i1l1466:	
;SC8F052_IO_C.c: 237: k_state = 4;
	movlw	low(04h)
	movwf	(Timer_Isr@k_state)
	goto	i1l639
	line	241
	
i1l1468:	
;SC8F052_IO_C.c: 241: if (k_current == 1) { k_timer = 0; k_state = 4; }
		decf	((Timer_Isr@k_current)),w
	btfss	status,2
	goto	u48_21
	goto	u48_20
u48_21:
	goto	i1l639
u48_20:
	goto	i1l1464
	line	244
	
i1l1474:	
;SC8F052_IO_C.c: 244: if (k_current == 1) {
		decf	((Timer_Isr@k_current)),w
	btfss	status,2
	goto	u49_21
	goto	u49_20
u49_21:
	goto	i1l1480
u49_20:
	line	245
	
i1l1476:	
;SC8F052_IO_C.c: 245: if (++k_timer >= 80) k_state = 0;
	incf	(Timer_Isr@k_timer),f
	skipnz
	incf	(Timer_Isr@k_timer+1),f
	movlw	0
	subwf	((Timer_Isr@k_timer+1)),w
	movlw	050h
	skipnz
	subwf	((Timer_Isr@k_timer)),w
	skipc
	goto	u50_21
	goto	u50_20
u50_21:
	goto	i1l624
u50_20:
	goto	i1l1454
	line	246
	
i1l1480:	
	clrf	(Timer_Isr@k_timer)
	clrf	(Timer_Isr@k_timer+1)
	goto	i1l639
	line	219
	
i1l1484:	
	movf	(Timer_Isr@k_state),w
	; Switch size 1, requested type "space"
; Number of cases is 5, Range of values is 0 to 4
; switch strategies available:
; Name         Instructions Cycles
; direct_byte           11     6 (fixed)
; simple_byte           16     9 (average)
; jumptable            260     6 (fixed)
;	Chosen strategy is direct_byte

	movwf fsr
	movlw	5
	subwf	fsr,w
skipnc
goto i1l639
movlw high(i1S1572)
movwf pclath
	movlw low(i1S1572)
	addwf fsr,w
	movwf pc
psect	swtext2,local,class=CONST,delta=2
global __pswtext2
__pswtext2:
i1S1572:
	ljmp	i1l1440
	ljmp	i1l1446
	ljmp	i1l1456
	ljmp	i1l1468
	ljmp	i1l1474
psect	text3

	line	248
	
i1l624:	
	line	250
	
i1l639:	
	movf	(??_Timer_Isr+5),w
	movwf	btemp+1
	movf	(??_Timer_Isr+4),w
	movwf	pclath
	movf	(??_Timer_Isr+3),w
	movwf	fsr0
	swapf	(??_Timer_Isr+2)^0FFFFFF80h,w
	movwf	status
	swapf	saved_w,f
	swapf	saved_w,w
	retfie
	opt stack 0
GLOBAL	__end_of_Timer_Isr
	__end_of_Timer_Isr:
	signat	_Timer_Isr,89
	global	___bmul

;; *************** function ___bmul *****************
;; Defined at:
;;		line 4 in file "D:\wxchat\xwechat_files\wxid_y9zv78kbsb4x22_9c1d\msg\file\2025-12\SCMCU_IDE_V2.00.16\data\sources\common\Umul8.c"
;; Parameters:    Size  Location     Type
;;  multiplier      1    wreg     unsigned char 
;;  multiplicand    1    0[COMMON] unsigned char 
;; Auto vars:     Size  Location     Type
;;  multiplier      1    2[COMMON] unsigned char 
;;  product         1    1[COMMON] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 100/0
;;		On exit  : 100/0
;;		Unchanged: 100/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         1       0       0
;;      Locals:         2       0       0
;;      Temps:          0       0       0
;;      Totals:         3       0       0
;;Total ram usage:        3 bytes
;; Hardware stack levels used:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_Timer_Isr
;; This function uses a non-reentrant model
;;
psect	text4,local,class=CODE,delta=2,merge=1,group=1
	file	"D:\wxchat\xwechat_files\wxid_y9zv78kbsb4x22_9c1d\msg\file\2025-12\SCMCU_IDE_V2.00.16\data\sources\common\Umul8.c"
	line	4
global __ptext4
__ptext4:	;psect for function ___bmul
psect	text4
	file	"D:\wxchat\xwechat_files\wxid_y9zv78kbsb4x22_9c1d\msg\file\2025-12\SCMCU_IDE_V2.00.16\data\sources\common\Umul8.c"
	line	4
	global	__size_of___bmul
	__size_of___bmul	equ	__end_of___bmul-___bmul
	
___bmul:	
;incstack = 0
	opt	stack 5
; Regs used in ___bmul: [wreg+status,2+status,0]
;___bmul@multiplier stored from wreg
	movwf	(___bmul@multiplier)
	line	6
	
i1l1394:	
	clrf	(___bmul@product)
	line	43
	
i1l1396:	
	btfss	(___bmul@multiplier),(0)&7
	goto	u34_21
	goto	u34_20
u34_21:
	goto	i1l1400
u34_20:
	line	44
	
i1l1398:	
	movf	(___bmul@multiplicand),w
	addwf	(___bmul@product),f
	line	45
	
i1l1400:	
	clrc
	rlf	(___bmul@multiplicand),f
	line	46
	
i1l1402:	
	clrc
	rrf	(___bmul@multiplier),f
	line	47
	movf	((___bmul@multiplier)),w
	btfss	status,2
	goto	u35_21
	goto	u35_20
u35_21:
	goto	i1l1396
u35_20:
	line	50
	
i1l1404:	
	movf	(___bmul@product),w
	line	51
	
i1l666:	
	return
	opt stack 0
GLOBAL	__end_of___bmul
	__end_of___bmul:
	signat	___bmul,8313
	global	_Drive_Single_Segment

;; *************** function _Drive_Single_Segment *****************
;; Defined at:
;;		line 132 in file "C:\Users\17612\Desktop\»ù´¡¾í·¢°ô\»ù´¡¾í·¢°ô\SC8F052_IO_C.c"
;; Parameters:    Size  Location     Type
;;  pair            1    wreg     PTR const unsigned char 
;;		 -> Pin_Map(42), 
;; Auto vars:     Size  Location     Type
;;  pair            1    2[COMMON] PTR const unsigned char 
;;		 -> Pin_Map(42), 
;;  l               1    1[COMMON] unsigned char 
;;  h               1    0[COMMON] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath
;; Tracked objects:
;;		On entry : 100/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1
;;      Params:         0       0       0
;;      Locals:         3       0       0
;;      Temps:          0       0       0
;;      Totals:         3       0       0
;;Total ram usage:        3 bytes
;; Hardware stack levels used:    2
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_Timer_Isr
;; This function uses a non-reentrant model
;;
psect	text5,local,class=CODE,delta=2,merge=1,group=0
	file	"C:\Users\17612\Desktop\»ù´¡¾í·¢°ô\»ù´¡¾í·¢°ô\SC8F052_IO_C.c"
	line	132
global __ptext5
__ptext5:	;psect for function _Drive_Single_Segment
psect	text5
	file	"C:\Users\17612\Desktop\»ù´¡¾í·¢°ô\»ù´¡¾í·¢°ô\SC8F052_IO_C.c"
	line	132
	global	__size_of_Drive_Single_Segment
	__size_of_Drive_Single_Segment	equ	__end_of_Drive_Single_Segment-_Drive_Single_Segment
	
_Drive_Single_Segment:	
;incstack = 0
	opt	stack 4
; Regs used in _Drive_Single_Segment: [wreg-fsr0h+status,2+status,0+pclath]
;Drive_Single_Segment@pair stored from wreg
	movwf	(Drive_Single_Segment@pair)
	line	136
	
i1l1368:	
;SC8F052_IO_C.c: 136: TRISA |= 0b00000111;
	movlw	low(07h)
	bsf	status, 5	;RP0=1, select bank1
	iorwf	(133)^080h,f	;volatile
	line	138
;SC8F052_IO_C.c: 138: TRISB |= 0b00010111;
	movlw	low(017h)
	bcf	status, 5	;RP0=0, select bank0
	iorwf	(5),f	;volatile
	line	142
	
i1l1370:	
;SC8F052_IO_C.c: 142: unsigned char h = pair[0];
	movf	(Drive_Single_Segment@pair),w
	movwf	fsr0
	fcall	stringdir
	movwf	(Drive_Single_Segment@h)
	line	144
	
i1l1372:	
;SC8F052_IO_C.c: 144: unsigned char l = pair[1];
	movf	(Drive_Single_Segment@pair),w
	addlw	01h
	movwf	fsr0
	fcall	stringdir
	movwf	(Drive_Single_Segment@l)
	line	146
	
i1l1374:	
;SC8F052_IO_C.c: 146: if (h == 0 || l == 0) return;
	movf	((Drive_Single_Segment@h)),w
	btfsc	status,2
	goto	u32_21
	goto	u32_20
u32_21:
	goto	i1l584
u32_20:
	
i1l1376:	
	movf	((Drive_Single_Segment@l)),w
	btfss	status,2
	goto	u33_21
	goto	u33_20
u33_21:
	goto	i1l1380
u33_20:
	goto	i1l584
	line	154
;SC8F052_IO_C.c: 154: case 1: TRISA &= ~(1<<1); RA1 = 1; break;
	
i1l586:	
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(1/8),(1)&7	;volatile
	bsf	(1073/8)^080h,(1073)&7	;volatile
	goto	i1l1384
	line	156
;SC8F052_IO_C.c: 156: case 2: TRISA &= ~(1<<0); RA0 = 1; break;
	
i1l588:	
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(0/8),(0)&7	;volatile
	bsf	(1072/8)^080h,(1072)&7	;volatile
	goto	i1l1384
	line	158
;SC8F052_IO_C.c: 158: case 3: TRISB &= ~(1<<0); RB0 = 1; break;
	
i1l589:	
	bcf	(5)+(0/8),(0)&7	;volatile
	bsf	(48/8),(48)&7	;volatile
	goto	i1l1384
	line	160
;SC8F052_IO_C.c: 160: case 4: TRISB &= ~(1<<1); RB1 = 1; break;
	
i1l590:	
	bcf	(5)+(1/8),(1)&7	;volatile
	bsf	(49/8),(49)&7	;volatile
	goto	i1l1384
	line	162
;SC8F052_IO_C.c: 162: case 5: TRISA &= ~(1<<2); RA2 = 1; break;
	
i1l591:	
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(2/8),(2)&7	;volatile
	bsf	(1074/8)^080h,(1074)&7	;volatile
	goto	i1l1384
	line	164
;SC8F052_IO_C.c: 164: case 6: TRISB &= ~(1<<4); RB4 = 1; break;
	
i1l592:	
	bcf	(5)+(4/8),(4)&7	;volatile
	bsf	(52/8),(52)&7	;volatile
	goto	i1l1384
	line	152
	
i1l1380:	
	movf	(Drive_Single_Segment@h),w
	; Switch size 1, requested type "space"
; Number of cases is 6, Range of values is 1 to 6
; switch strategies available:
; Name         Instructions Cycles
; direct_byte           15     9 (fixed)
; simple_byte           19    10 (average)
; jumptable            263     9 (fixed)
;	Chosen strategy is direct_byte

	addlw	-1
	skipc
goto i1l1384
	movwf fsr
	movlw	6
	subwf	fsr,w
skipnc
goto i1l1384
movlw high(i1S1574)
movwf pclath
	movlw low(i1S1574)
	addwf fsr,w
	movwf pc
psect	swtext3,local,class=CONST,delta=2
global __pswtext3
__pswtext3:
i1S1574:
	ljmp	i1l586
	ljmp	i1l588
	ljmp	i1l589
	ljmp	i1l590
	ljmp	i1l591
	ljmp	i1l592
psect	text5

	line	172
;SC8F052_IO_C.c: 172: case 1: TRISA &= ~(1<<1); RA1 = 0; break;
	
i1l594:	
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(1/8),(1)&7	;volatile
	bcf	(1073/8)^080h,(1073)&7	;volatile
	goto	i1l584
	line	174
;SC8F052_IO_C.c: 174: case 2: TRISA &= ~(1<<0); RA0 = 0; break;
	
i1l596:	
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(0/8),(0)&7	;volatile
	bcf	(1072/8)^080h,(1072)&7	;volatile
	goto	i1l584
	line	176
;SC8F052_IO_C.c: 176: case 3: TRISB &= ~(1<<0); RB0 = 0; break;
	
i1l597:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	(5)+(0/8),(0)&7	;volatile
	bcf	(48/8),(48)&7	;volatile
	goto	i1l584
	line	178
;SC8F052_IO_C.c: 178: case 4: TRISB &= ~(1<<1); RB1 = 0; break;
	
i1l598:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	(5)+(1/8),(1)&7	;volatile
	bcf	(49/8),(49)&7	;volatile
	goto	i1l584
	line	180
;SC8F052_IO_C.c: 180: case 5: TRISA &= ~(1<<2); RA2 = 0; break;
	
i1l599:	
	bsf	status, 5	;RP0=1, select bank1
	bcf	(133)^080h+(2/8),(2)&7	;volatile
	bcf	(1074/8)^080h,(1074)&7	;volatile
	goto	i1l584
	line	182
;SC8F052_IO_C.c: 182: case 6: TRISB &= ~(1<<4); RB4 = 0; break;
	
i1l600:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	(5)+(4/8),(4)&7	;volatile
	bcf	(52/8),(52)&7	;volatile
	goto	i1l584
	line	170
	
i1l1384:	
	movf	(Drive_Single_Segment@l),w
	; Switch size 1, requested type "space"
; Number of cases is 6, Range of values is 1 to 6
; switch strategies available:
; Name         Instructions Cycles
; direct_byte           15     9 (fixed)
; simple_byte           19    10 (average)
; jumptable            263     9 (fixed)
;	Chosen strategy is direct_byte

	addlw	-1
	skipc
goto i1l584
	movwf fsr
	movlw	6
	subwf	fsr,w
skipnc
goto i1l584
movlw high(i1S1576)
movwf pclath
	movlw low(i1S1576)
	addwf fsr,w
	movwf pc
psect	swtext4,local,class=CONST,delta=2
global __pswtext4
__pswtext4:
i1S1576:
	ljmp	i1l594
	ljmp	i1l596
	ljmp	i1l597
	ljmp	i1l598
	ljmp	i1l599
	ljmp	i1l600
psect	text5

	line	186
	
i1l584:	
	return
	opt stack 0
GLOBAL	__end_of_Drive_Single_Segment
	__end_of_Drive_Single_Segment:
	signat	_Drive_Single_Segment,4217
global	___latbits
___latbits	equ	0
	global	btemp
	btemp set 07Eh

	DABS	1,126,2	;btemp
	global	wtemp0
	wtemp0 set btemp+0
	end
