 LIST P=18F4550            ; Directiva para definir el procesador
#include <P18F4550.INC>   ; Inclusión del archivo de definiciones específicas del procesador

    ; Configuración del microcontrolador
    CONFIG PLLDIV=1        ; Divisor del PLL (No se aplica)
    CONFIG CPUDIV=OSC1_PLL2; Divisor de la velocidad del CPU
    CONFIG USBDIV=2        ; Divisor del USB (No se aplica)
    CONFIG FOSC=INTOSCIO_EC; Configuración del oscilador interno y del pin RA6 para USB
    CONFIG FCMEN=OFF       ; Monitoreo del reloj deshabilitado
    CONFIG IESO=OFF        ; Arranque de oscilador de baja potencia deshabilitado
    CONFIG PWRT=ON         ; Temporizador de encendido habilitado
    CONFIG BOR=OFF         ; Restablecimiento por bajo voltaje deshabilitado
    CONFIG BORV=3          ; Nivel de restablecimiento por bajo voltaje
    CONFIG VREGEN=ON       ; Regulador de voltaje del USB habilitado
    CONFIG WDT=OFF         ; Perro guardián deshabilitado
    CONFIG WDTPS=32768     ; Temporizador del perro guardián
    CONFIG CCP2MX=ON       ; Multiplexación del CCP2
    CONFIG PBADEN=OFF      ; Puertos B como entradas digitales
    CONFIG LPT1OSC=OFF     ; Timer1 en modo de baja potencia
    CONFIG MCLRE=ON        ; Restablecimiento maestro habilitado
    CONFIG STVREN=ON       ; Restablecimiento en desbordamiento del stack habilitado
    CONFIG LVP=OFF         ; Programación en bajo voltaje deshabilitada
    CONFIG ICPRT=OFF       ; Puerto ICSP deshabilitado
    CONFIG XINST=OFF       ; Juego de instrucciones extendidas deshabilitado
    CONFIG CP0=OFF         ; Bloque de código 0 no protegido
    CONFIG CP1=OFF         ; Bloque de código 1 no protegido
    CONFIG CP2=OFF         ; Bloque de código 2 no protegido
    CONFIG CP3=OFF         ; Bloque de código 3 no protegido
    CONFIG CPB=ON          ; Sector de arranque protegido
    CONFIG CPD=OFF         ; EEPROM no protegida
    CONFIG WRT0=OFF        ; Bloque de código 0 no protegido contra escritura
    CONFIG WRT1=OFF        ; Bloque de código 1 no protegido contra escritura
    CONFIG WRT2=OFF        ; Bloque de código 2 no protegido contra escritura
    CONFIG WRT3=OFF        ; Bloque de código 3 no protegido contra escritura
    CONFIG WRTC=OFF        ; Configuración de registro no protegida
    CONFIG WRTB=ON         ; Bloque de arranque no protegido
    CONFIG WRTD=OFF        ; EEPROM de datos no protegida
    CONFIG EBTR0=OFF       ; Tabla de lectura 0 no protegida
    CONFIG EBTR1=OFF       ; Tabla de lectura 1 no protegida
    CONFIG EBTR2=OFF       ; Tabla de lectura 2 no protegida
    CONFIG EBTR3=OFF       ; Tabla de lectura 3 no protegida
    CONFIG EBTRB=OFF       ; Tabla de arranque no protegida

	CBLOCK 0x0    ; Reserva de espacio para variables
	ENDC
CONS EQU 0x0C
CONS_1 EQU 0x0D
CON EQU 0x0F
	org 0         ; Inicio del programa en la dirección 0 de la memoria


    
    ;-------------------------------------------------------------
    ; CONFIGURACION DE PUERTOS

	MOVLW 0X03    ; Configura el puerto A como entradas
	MOVWF TRISA
	clrf TRISB    ; Configura el puerto B como salidas
	

    ;-------------------------------------------------------------
    ; Deshabilitación de módulos periféricos

	clrf ADCON0    ; Desactiva el módulo ADC
	movlw 0x0F
	movwf ADCON1    ; Todas las entradas digitales
	movlw 0x07
	movwf CMCON    ; Desactiva el módulo comparador
            
	    
    ;-------------------------------------------------------------
    ; CUERPO DE PROGRAMA
    
ESTADO_0    MOVLW 0x3F 
	    MOVWF PORTB
	    CALL RET_1S	
	    CALL preguntas
	    ADDWF PCL,F
	    BRA ESTADO_15
	    BRA ESTADO_15
	    BRA ESTADO_4
	    BRA ESTADO_15
;-------------------------------------------------------------
ESTADO_1    MOVLW 0x06
	    MOVWF PORTB
	    CALL RET_1S
	    CALL preguntas
	    ADDWF PCL,F
	    BRA ESTADO_0
	    BRA ESTADO_0
	    BRA ESTADO_4
	    BRA ESTADO_0

ESTADO_2    MOVLW 0x5B
	    MOVWF PORTB
	    CALL RET_1S
	    CALL preguntas
	    ADDWF PCL,F
	    BRA ESTADO_0
	    BRA ESTADO_1
	    BRA ESTADO_4
	    BRA ESTADO_0 
;-------------------------------------------------------------	
ESTADO_3    MOVLW 0x4F 
	    MOVWF PORTB
	    CALL RET_1S
	    CALL preguntas
	    ADDWF PCL,F
	    BRA ESTADO_0
	    BRA ESTADO_2
	    BRA ESTADO_4
	    BRA ESTADO_0 
;-------------------------------------------------------------
ESTADO_4    MOVLW 0x66
	    MOVWF PORTB
	    CALL RET_1S
	    CALL preguntas
	    ADDWF PCL,F
	    BRA ESTADO_3
	    BRA ESTADO_3
	    BRA ESTADO_8
	    BRA ESTADO_0 
;-------------------------------------------------------------	    
ESTADO_5    MOVLW 0x6D
	    MOVWF PORTB
	    CALL RET_1S
	    CALL preguntas
	    ADDWF PCL,F
	    BRA ESTADO_3
	    BRA ESTADO_4
	    BRA ESTADO_8
	    BRA ESTADO_0 
;-------------------------------------------------------------
ESTADO_6    MOVLW 0x7D
	    MOVWF PORTB
	    CALL RET_1S
	    CALL preguntas
	    ADDWF PCL,F
	    BRA ESTADO_3
	    BRA ESTADO_5
	    BRA ESTADO_8
	    BRA ESTADO_5
;-------------------------------------------------------------
ESTADO_7    MOVLW 0x07
	    MOVWF PORTB
	    CALL RET_1S
	    CALL preguntas
	    ADDWF PCL,F
	    BRA ESTADO_6
	    BRA ESTADO_6
	    BRA ESTADO_8
	    BRA ESTADO_5
;-------------------------------------------------------------
ESTADO_8    MOVLW 0x7F
	    MOVWF PORTB
	    CALL RET_1S
	    CALL preguntas
	    ADDWF PCL,F
	    BRA ESTADO_6
	    BRA ESTADO_7
	    BRA ESTADO_10
	    BRA ESTADO_8
;-------------------------------------------------------------	    
ESTADO_9    MOVLW 0x6F
	    MOVWF PORTB
	    CALL RET_1S
	    CALL preguntas
	    ADDWF PCL,F
	    BRA ESTADO_6
	    BRA ESTADO_8
	    BRA ESTADO_12
	    BRA ESTADO_5
;-------------------------------------------------------------	    
ESTADO_10   MOVLW 0x77
	    MOVWF PORTB
	    CALL RET_1S
	    CALL preguntas
	    ADDWF PCL,F
	    BRA ESTADO_9
	    BRA ESTADO_9
	    BRA ESTADO_12
	    BRA ESTADO_5
;-------------------------------------------------------------	 
ESTADO_11   MOVLW 0x7C
	    MOVWF PORTB
	    CALL RET_1S
	    CALL preguntas
	    ADDWF PCL,F
	    BRA ESTADO_9
	    BRA ESTADO_10
	    BRA ESTADO_12
	    BRA ESTADO_10
;-------------------------------------------------------------	    
ESTADO_12   MOVLW 0x39
	    MOVWF PORTB
	    CALL RET_1S
	    CALL preguntas
	    ADDWF PCL,F
	    BRA ESTADO_9
	    BRA ESTADO_11
	    BRA ESTADO_0
	    BRA ESTADO_10
;-------------------------------------------------------------	    
ESTADO_13   MOVLW 0x5E
	    MOVWF PORTB
	    CALL RET_1S
	    CALL preguntas
	    ADDWF PCL,F
	    BRA ESTADO_12
	    BRA ESTADO_12
	    BRA ESTADO_0
	    BRA ESTADO_10
;-------------------------------------------------------------
ESTADO_14   MOVLW 0x79
	    MOVWF PORTB
	    CALL RET_1S
	    CALL preguntas
	    ADDWF PCL,F
	    BRA ESTADO_12
	    BRA ESTADO_13
	    BRA ESTADO_0
	    BRA ESTADO_10
;-------------------------------------------------------------	    
ESTADO_15   MOVLW 0x71
	    MOVWF PORTB
	    CALL RET_1S
	    CALL preguntas
	    ADDWF PCL,F
	    BRA ESTADO_12
	    BRA ESTADO_14
	    BRA ESTADO_0
	    BRA ESTADO_10
;-------------------------------------------------------------	    
;PREGUNTAS DEL ESTADO CERO 
preguntas
PRE_00      MOVLW 0X00
	    CPFSEQ PORTA
	    BRA PRE_01
	    RETLW 0X00	    
	     
PRE_01      MOVLW 0X01
	    CPFSEQ PORTA
	    BRA PRE_02
	    RETLW 0X02	
	     
PRE_02      MOVLW 0X02-
	    CPFSEQ PORTA
	    BRA PRE_03
	    RETLW 0X03	
	     
PRE_03      MOVLW 0X03
	    CPFSEQ PORTA
	    BRA PRE_00
	    RETLW 0X00
;-------------------------------------------------------------  
;PREGUNTAS DEL ESTADO UNO     
PRE_10      MOVLW 0X00
	    CPFSEQ PORTA
	    BRA PRE_11
	    RETLW 0X00	    
	     
PRE_11      MOVLW 0X01
	    CPFSEQ PORTA
	    BRA PRE_12
	    RETLW 0X02	
	     
PRE_12      MOVLW 0X02
	    CPFSEQ PORTA
	    BRA PRE_13
	    RETLW 0X03	
	     
PRE_13      MOVLW 0X03
	    CPFSEQ PORTA
	    BRA PRE_10
	    RETLW 0X00
;-------------------------------------------------------------
;PREGUNTAS DEL ESTADO DOS
PRE_20      MOVLW 0X00
	    CPFSEQ PORTA
	    BRA PRE_21
	    RETLW 0X00	    
	     
PRE_21      MOVLW 0X01
	    CPFSEQ PORTA
	    BRA PRE_22
	    RETLW 0X02	
	     
PRE_22      MOVLW 0X02
	    CPFSEQ PORTA
	    BRA PRE_23
	    RETLW 0X03	
	     
PRE_23      MOVLW 0X03
	    CPFSEQ PORTA
	    BRA PRE_20
	    RETLW 0X00
;-------------------------------------------------------------
;PREGUNTAS DEL ESTADO TRES
PRE_30      MOVLW 0X00
	    CPFSEQ PORTA
	    BRA PRE_31
	    RETLW 0X00	    
	     
PRE_31      MOVLW 0X01
	    CPFSEQ PORTA
	    BRA PRE_32
	    RETLW 0X02	
	     
PRE_32      MOVLW 0X02
	    CPFSEQ PORTA
	    BRA PRE_33
	    RETLW 0X03	
	     
PRE_33      MOVLW 0X03
	    CPFSEQ PORTA
	    BRA PRE_30
	    RETLW 0X00
;---------------------------------------
;PREGUNTAS DEL ESTADO CUATRO    
PRE_40      MOVLW 0X00
	    CPFSEQ PORTA
	    BRA PRE_41
	    RETLW 0X00	    
	     
PRE_41      MOVLW 0X01
	    CPFSEQ PORTA
	    BRA PRE_42
	    RETLW 0X02	
	     
PRE_42      MOVLW 0X02
	    CPFSEQ PORTA
	    BRA PRE_43
	    RETLW 0X03	
	     
PRE_43      MOVLW 0X03
	    CPFSEQ PORTA
	    BRA PRE_40
	    RETLW 0X00	 
;-------------------------------------------------------------   
;PREGUNTAS DEL ESTADO CINCO   
PRE_50      MOVLW 0X00
	    CPFSEQ PORTA
	    BRA PRE_51
	    RETLW 0X00	    
	     
PRE_51      MOVLW 0X01
	    CPFSEQ PORTA
	    BRA PRE_52
	    RETLW 0X02	
	     
PRE_52      MOVLW 0X02
	    CPFSEQ PORTA
	    BRA PRE_53
	    RETLW 0X03	
	     
PRE_53      MOVLW 0X03
	    CPFSEQ PORTA
	    BRA PRE_50
	    RETLW 0X00	 
;-------------------------------------------------------------
;PREGUNTAS DEL ESTADO SEIS    
PRE_60      MOVLW 0X00
	    CPFSEQ PORTA
	    BRA PRE_61
	    RETLW 0X00	    
	     
PRE_61      MOVLW 0X01
	    CPFSEQ PORTA
	    BRA PRE_62
	    RETLW 0X02	
	     
PRE_62      MOVLW 0X02
	    CPFSEQ PORTA
	    BRA PRE_63
	    RETLW 0X03	
	     
PRE_63      MOVLW 0X03
	    CPFSEQ PORTA
	    BRA PRE_60
	    RETLW 0X00
;-------------------------------------------------------------
;PREGUNTAS DEL ESTADO SIETE    
PRE_70      MOVLW 0X00
	    CPFSEQ PORTA
	    BRA PRE_71
	    RETLW 0X00	    
	     
PRE_71      MOVLW 0X01
	    CPFSEQ PORTA
	    BRA PRE_72
	    RETLW 0X02	
	     
PRE_72      MOVLW 0X02
	    CPFSEQ PORTA
	    BRA PRE_73
	    RETLW 0X03	
	     
PRE_73      MOVLW 0X03
	    CPFSEQ PORTA
	    BRA PRE_70
	    RETLW 0X00
;-------------------------------------------------------------	     
;PREGUNTAS DEL ESTADO OCHO   
PRE_80      MOVLW 0X00
	    CPFSEQ PORTA
	    BRA PRE_81
	    RETLW 0X00	    
	     
PRE_81      MOVLW 0X01
	    CPFSEQ PORTA
	    BRA PRE_82
	    RETLW 0X02	
	     
PRE_82      MOVLW 0X02
	    CPFSEQ PORTA
	    BRA PRE_83
	    RETLW 0X03	
	     
PRE_83      MOVLW 0X03
	    CPFSEQ PORTA
	    BRA PRE_80
	    RETLW 0X00
;-------------------------------------------------------------	 	     
;PREGUNTAS DEL ESTADO NUEVE  
PRE_90      MOVLW 0X00
	    CPFSEQ PORTA
	    BRA PRE_91
	    RETLW 0X00	    
	     
PRE_91      MOVLW 0X01
	    CPFSEQ PORTA
	    BRA PRE_92
	    RETLW 0X02	
	     
PRE_92      MOVLW 0X02
	    CPFSEQ PORTA
	    BRA PRE_93
	    RETLW 0X03	
	     
PRE_93      MOVLW 0X03
	    CPFSEQ PORTA
	    BRA PRE_90
	    RETLW 0X00
;-------------------------------------------------------------	     
;PREGUNTAS DEL ESTADO DIEZ    
PRE_A0      MOVLW 0X00
	    CPFSEQ PORTA
	    BRA PRE_A1
	    RETLW 0X00	    
	     
PRE_A1      MOVLW 0X01
	    CPFSEQ PORTA
	    BRA PRE_A2
	    RETLW 0X02	
	     
PRE_A2      MOVLW 0X02
	    CPFSEQ PORTA
	    BRA PRE_A3
	    RETLW 0X03	
	     
PRE_A3      MOVLW 0X03
	    CPFSEQ PORTA
	    BRA PRE_A0
	    RETLW 0X00
;------------------------------------------------------------- 	     
;PREGUNTAS DEL ESTADO ONCE    
PRE_B0      MOVLW 0X00
	    CPFSEQ PORTA
	    BRA PRE_B1
	    RETLW 0X00	    
	     
PRE_B1      MOVLW 0X01
	    CPFSEQ PORTA
	    BRA PRE_B2
	    RETLW 0X02	
	     
PRE_B2      MOVLW 0X02
	    CPFSEQ PORTA
	    BRA PRE_B3
	    RETLW 0X03	
	     
PRE_B3      MOVLW 0X03
	    CPFSEQ PORTA
	    BRA PRE_B0
	    RETLW 0X00
;-------------------------------------------------------------
;PREGUNTAS DEL ESTADO DOCE   
PRE_C0      MOVLW 0X00
	    CPFSEQ PORTA
	    BRA PRE_C1
	    RETLW 0X00	    
	     
PRE_C1      MOVLW 0X01
	    CPFSEQ PORTA
	    BRA PRE_C2
	    RETLW 0X02	
	     
PRE_C2      MOVLW 0X02
	    CPFSEQ PORTA
	    BRA PRE_C3
	    RETLW 0X03	
	     
PRE_C3      MOVLW 0X03
	    CPFSEQ PORTA
	    BRA PRE_C0
	    RETLW 0X00
;-------------------------------------------------------------	     
;PREGUNTAS DEL ESTADO TRECE   
PRE_D0      MOVLW 0X00
	    CPFSEQ PORTA
	    BRA PRE_D1
	    RETLW 0X00	    
	     
PRE_D1      MOVLW 0X01
	    CPFSEQ PORTA
	    BRA PRE_D2
	    RETLW 0X02	
	     
PRE_D2      MOVLW 0X02
	    CPFSEQ PORTA
	    BRA PRE_D3
	    RETLW 0X03	
	     
PRE_D3      MOVLW 0X03
	    CPFSEQ PORTA
	    BRA PRE_D0
	    RETLW 0X00
;-------------------------------------------------------------
;PREGUNTAS DEL ESTADO CATORCE    
PRE_E0      MOVLW 0X00
	    CPFSEQ PORTA
	    BRA PRE_E1
	    RETLW 0X00	    
	     
PRE_E1      MOVLW 0X01
	    CPFSEQ PORTA
	    BRA PRE_E2
	    RETLW 0X02	
	     
PRE_E2      MOVLW 0X02
	    CPFSEQ PORTA
	    BRA PRE_E3
	    RETLW 0X03	
	     
PRE_E3      MOVLW 0X03
	    CPFSEQ PORTA
	    BRA PRE_E0
	    RETLW 0X00
;-------------------------------------------------------------	     
;PREGUNTAS DEL ESTADO QUINCE  
PRE_F0     MOVLW 0X00
	    CPFSEQ PORTA
	    BRA PRE_F1
	    RETLW 0X00	    
	     
PRE_F1      MOVLW 0X01
	    CPFSEQ PORTA
	    BRA PRE_F2
	    RETLW 0X02	
	     
PRE_F2      MOVLW 0X02
	    CPFSEQ PORTA
	    BRA PRE_F3
	    RETLW 0X03	
	     
PRE_F3      MOVLW 0X03
	    CPFSEQ PORTA
	    BRA PRE_F0
	    RETLW 0X00

;------------------------------------------------------------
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


