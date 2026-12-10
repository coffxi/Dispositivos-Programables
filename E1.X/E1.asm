 LIST P=18F4550 				;directive to define processor
		#include <P18F4550.INC> 	;processor specific variable definitions
 
    	;CONFIG1L dir 300000h 		20
		CONFIG	PLLDIV=1	 	; 
		CONFIG	CPUDIV=OSC1_PLL2 ;CUANDO SE USA 	
		CONFIG	USBDIV=2

		;CONFIG1H dir 300001h	   08
		CONFIG	FOSC=INTOSCIO_EC	;OSCILADOR INTERNO, RA6 COMO PIN, USB USA OSC EC
		CONFIG	FCMEN=OFF       ;DESHABILITDO EL MONITOREO DEL RELOJ
		CONFIG	IESO=OFF
		;CONFIG2L DIR 300002H	   	38
		CONFIG	PWRT=ON         ;PWRT HABILITADO
		CONFIG  BOR=OFF		 	;BROWN OUT RESET DESHABILITADO
		CONFIG BORV=3			;RESET AL MINIMO VOLTAJE NO UTILZADO EN ESTE CASO
		CONFIG	VREGEN=ON	 	;REULADOR DE USB ENCENDIDO
		;CONFIG2H DIR 300003H	   	1E
		CONFIG	WDT=OFF         ;WACH DOG DESHABILITADO
		CONFIG WDTPS=32768      ;TIMER DEL WATCHDOG 
		;CONFIG3H DIR 300005H 	   	81
		CONFIG	CCP2MX=ON	 	;CCP2 MULTIPLEXADAS CON RC1	
		CONFIG	PBADEN=OFF      ;PUERTO B PINES DEL 0 AL 4 ENTRADAS DIGITALES
		CONFIG  LPT1OSC=OFF	 	;TIMER1 CONFIURADO PARA OPERAR EN BAJA POTENCIA
		CONFIG	MCLRE=ON        ;MASTER CLEAR HABILITADO
		;CONFIG4L DIR 300006H	   	81
		CONFIG	STVREN=ON	 	;SI EL STACK SE LLENA CAUSE RESET		
		CONFIG	LVP=OFF		 	;PROGRAMACIÒN EN BAJO VOLTAJE APAGADO
		CONFIG	ICPRT=OFF	 	;REGISTRO ICPORT DESHABILITADO
		CONFIG	XINST=OFF  		;SET DE EXTENCION DE INSTRUCCIONES Y DIRECCIONAMIENTO INDEXADO DESHABILITADO
		;CONFIG5L DIR 300008H 		0F
		CONFIG	CP0=OFF		 	;LOS BLOQUES DEL CÒDIGO DE PROGRAMA
		CONFIG	CP1=OFF         ;NO ESTAN PROTEGIDOS
		CONFIG	CP2=OFF		 
		CONFIG	CP3=OFF
		;CONFIG5H DR 300009H  		80
		CONFIG	CPB=ON		 	;SECTOR BOOT ESTA PROTEGIDO
		CONFIG	CPD=OFF		 	;EEPROM N PROTEGIDA
		;CONFIG6L DIR 30000AH 		0F
		CONFIG	 WRT0=OFF	 	;BLOQUES NO PROTEGIDOS CONTRA ESCRITURA
		CONFIG	 WRT1=OFF
		CONFIG	 WRT2=OFF
		CONFIG	 WRT3=OFF

		;CONFIG6H DIR 30000BH		A0
		CONFIG	 WRTC=OFF	 	;CONFIGURACION DE REGISTROS NO PROTEGIDO
		CONFIG	 WRTB=ON	 	;BLOQUE BOOTEBLE NO PROTEGIDO
		CONFIG	 WRTD=OFF	 	;EEPROMDE DATOS NO PROTGIDA

		;CONFIG7L DIR 30000CH		0F
		CONFIG	 EBTR0=OFF	 	;TABLAS DE LETURA NO PROTEGIDAS
		CONFIG	 EBTR1=OFF
		CONFIG	 EBTR2=OFF
		CONFIG	 EBTR3=OFF

		;CONFIG7H DIR 30000DH		40
		CONFIG	 EBTRB=OFF	 	;TABLAS NO PROTEGIDAS

 	CBLOCK 0x0			; PARA VARIABLES
 
 	ENDC 
CONS EQU 0x0C
CONS_1 EQU 0x0D
CON EQU 0x0E
 		org 0					; DIRECCION 0 DE LA MEMORIA
 
;-------------------------------------------------------------	
; CONFIGURACION DE PUERTOS
	
    		MOVLW 0X7F
		MOVWF TRISA 
		clrf TRISB
 		clrf TRISC			; 
    		clrf TRISD
    		clrf TRISE

;//------------------------------------------------------
; ahora viene la deshabilitación de modulos (pheriperals)
;***
 		clrf ADCON0 			; desactiva el CAD
 		movlw 0x0F 
 		movwf ADCON1 			; todas las entradas digitales

 		movlw 0x07 
 		movwf CMCON 			;desactiva el modulo comparador
 	
 	
;//-------------------------------------------
; CUERPO DE PROGRAMA

       BRA PRE_0
 
TABLA       ADDWF PCL,F ; Inicio de la tabla
	    RETLW 0x3F  ; 0  
	    RETLW 0x06  ; 1 
	    RETLW 0x5B  ; 2  
	    RETLW 0x4F  ; 3  
	    RETLW 0x66  ; 4  
	    RETLW 0x6D  ; 5 
	    RETLW 0x7D  ; 6  
	    RETLW 0x07  ; 7 
	    RETLW 0x7F  ; 8  
	    RETLW 0x6F  ; 9  
	    RETLW 0x77  ; A
	    RETLW 0x7C  ; B
	    RETLW 0x39  ; C
	    RETLW 0x5E  ; D 
	    RETLW 0x79  ; E 
	    RETLW 0x71  ; F  
	    
;--------------------------------------------
;PREGUNTAS
PRE_0       MOVF PORTA,W
            ANDLW b'00000011' 
            SUBLW 0x00
            BTFSS STATUS,Z 
            BRA PRE_1
            BRA M3_DES

PRE_1       MOVF PORTA,W
            ANDLW b'00000011'
            SUBLW 0x01
            BTFSS STATUS,Z
            BRA PRE_2
            BRA CON_DES 
	    
PRE_2       MOVF PORTA,W
            ANDLW b'00000011'
            SUBLW 0x02
            BTFSS STATUS,Z
            BRA PRE_3
            BRA M_4 

PRE_3       MOVF PORTA,W
            ANDLW b'00000011'
            SUBLW 0x03
            BTFSS STATUS,Z
            BRA PRE_0
            BRA M5_DES
;--------------------------------------------
CON_DES     CLRF CON
INI_DES     MOVF CON,W
            CALL TABLA
            MOVWF PORTB
            CALL RET_1S
	    
	    ; Verificar si CON es 0
            MOVF CON,W
            BTFSS STATUS,Z
	    MOVLW 0x1E    ; Si CON es 0, reiniciar CON a su valor inicial
            BRA INCRE_DES   ; Si CON no es 0, decrementar
            
            MOVWF CON
            BRA INI_DES      ; Volver al inicio del ciclo

INCRE_DES   DECF CON,F
            DECF CON,F
            BRA INI_DES

;--------------------------------------------
M_4         CLRF CON    
INI_4       MOVF CON,W
            CALL TABLA
            MOVWF PORTB
            CALL RET_1S
            MOVF CON,W
            SUBLW 0x18   
            BTFSS STATUS,Z
            BRA INCRE_4
            BRA PRE_0
	    
INCRE_4     INCF CON,F
            INCF CON,F
            INCF CON,F
            INCF CON,F
            INCF CON,F
            INCF CON,F
            INCF CON,F
            INCF CON,F
            BRA INI_4
;--------------------------------------------	    
M3_DES      CLRF CON    
INI_3       MOVF CON,W
            CALL TABLA
            MOVWF PORTB
            CALL RET_1S

            ; Verificar si CON es 0
            MOVF CON,W
            BTFSS STATUS,Z
            BRA INCRE_3   ; Si CON no es 0, decrementar
            MOVLW 0x1E    ; Si CON es 0, reiniciar CON a su valor inicial
            MOVWF CON
            BRA INI_3     ; Volver al inicio del ciclo

INCRE_3     DECF CON,F
            DECF CON,F
	    DECF CON,F
	    DECF CON,F
            DECF CON,F
	    DECF CON,F
            BRA INI_3

;--------------------------------------------
	    
M5_DES     CLRF CON    
INI_5       MOVF CON,W
            CALL TABLA
            MOVWF PORTB
            CALL RET_1S

            ; Verificar si CON es 0
            MOVF CON,W
            BTFSS STATUS,Z
            BRA INCRE_5  ; Si CON no es 0, decrementar
            MOVLW 0x1E    ; Si CON es 0, reiniciar CON a su valor inicial
            MOVWF CON
            BRA INI_5     ; Volver al inicio del ciclo

INCRE_5     DECF CON,F
            DECF CON,F
            DECF CON,F
            DECF CON,F
            DECF CON,F
            DECF CON,F
            DECF CON,F
            DECF CON,F
            DECF CON,F
            DECF CON,F
            BRA INI_5
;--------------------------------------------
;RETARDO
RET_1S      MOVLW d'500' ;500
            MOVWF CONS_1

RET_1M      MOVLW d'498' ;498
            MOVWF CONS

BUCLE       NOP
            DECFSZ CONS
            BRA BUCLE
            DECFSZ CONS_1
            BRA RET_1M

	    RETURN
	    END




