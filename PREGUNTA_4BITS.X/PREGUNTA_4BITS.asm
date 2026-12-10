    LIST P=18F4550                ; Directiva para definir procesador
    #include <P18F4550.INC>       ; Inclusión del archivo de definiciones específicas del procesador

    ; Configuración del microcontrolador
    CONFIG PLLDIV=1               ; Divisor del PLL (No se aplica)
    CONFIG CPUDIV=OSC1_PLL2       ; Divisor de la velocidad del CPU
    CONFIG USBDIV=2               ; Divisor del USB (No se aplica)
    CONFIG FOSC=INTOSCIO_EC       ; Configuración del oscilador interno y del pin RA6 para USB
    CONFIG FCMEN=OFF              ; Monitoreo del reloj deshabilitado
    CONFIG IESO=OFF               ; Arranque de oscilador de baja potencia deshabilitado
    CONFIG PWRT=ON                ; Temporizador de encendido habilitado
    CONFIG BOR=OFF                ; Restablecimiento por bajo voltaje deshabilitado
    CONFIG BORV=3                 ; Nivel de restablecimiento por bajo voltaje
    CONFIG VREGEN=ON              ; Regulador de voltaje del USB habilitado
    CONFIG WDT=OFF                ; Perro guardián deshabilitado
    CONFIG WDTPS=32768            ; Temporizador del perro guardián
    CONFIG CCP2MX=ON              ; Multiplexación del CCP2
    CONFIG PBADEN=OFF             ; Puertos B como entradas digitales
    CONFIG LPT1OSC=OFF            ; Timer1 en modo de baja potencia
    CONFIG MCLRE=ON               ; Restablecimiento maestro habilitado
    CONFIG STVREN=ON              ; Restablecimiento en desbordamiento del stack habilitado
    CONFIG LVP=OFF                ; Programación en bajo voltaje deshabilitada
    CONFIG ICPRT=OFF              ; Puerto ICSP deshabilitado
    CONFIG XINST=OFF              ; Juego de instrucciones extendidas deshabilitado
    CONFIG CP0=OFF                ; Bloque de código 0 no protegido
    CONFIG CP1=OFF                ; Bloque de código 1 no protegido
    CONFIG CP2=OFF                ; Bloque de código 2 no protegido
    CONFIG CP3=OFF                ; Bloque de código 3 no protegido
    CONFIG CPB=ON                 ; Sector de arranque protegido
    CONFIG CPD=OFF                ; EEPROM no protegida
    CONFIG WRT0=OFF               ; Bloque de código 0 no protegido contra escritura
    CONFIG WRT1=OFF               ; Bloque de código 1 no protegido contra escritura
    CONFIG WRT2=OFF               ; Bloque de código 2 no protegido contra escritura
    CONFIG WRT3=OFF               ; Bloque de código 3 no protegido contra escritura
    CONFIG WRTC=OFF               ; Configuración de registro no protegida
    CONFIG WRTB=ON                ; Bloque de arranque no protegido
    CONFIG WRTD=OFF               ; EEPROM de datos no protegida
    CONFIG EBTR0=OFF              ; Tabla de lectura 0 no protegida
    CONFIG EBTR1=OFF              ; Tabla de lectura 1 no protegida
    CONFIG EBTR2=OFF              ; Tabla de lectura 2 no protegida
    CONFIG EBTR3=OFF              ; Tabla de lectura 3 no protegida
    CONFIG EBTRB=OFF              ; Tabla de arranque no protegida

	CBLOCK 0x0                    ; Reserva de espacio para variables
	ENDC

        org 0                         ; Inicio del programa en la dirección 0 de la memoria
;------------------------------------------------------
; Deshabilitación de módulos periféricos
    clrf ADCON0                   ; Desactiva el módulo ADC
    movlw 0x0F
    movwf ADCON1                  ; Todas las entradas digitales
    movlw 0x07
    movwf CMCON                   ; Desactiva el módulo comparador
;------------------------------------------------------
; Configuración de puertos
    MOVLW 0X0F                    ; Configura el puerto A como entradas
    MOVWF TRISA
    CLRF TRISB                    ; Configura el puerto B como salidas
;------------------------------------------------------
; Cuerpo del programa
PRE_0:                         ; Etiqueta de inicio
    BTFSC PORTA,0             ; Verifica si el bit 0 del puerto A está limpio
    BRA DIS                   ; Si está limpio, salta a DIS
    BRA PRE_1                 ; Si está encendido, continúa con PRE_1
PRE_1:                         ; Etiqueta para verificar el siguiente bit
    BTFSS PORTA,1             ; Verifica si el bit 1 del puerto A está encendido
    BRA DIS                   ; Si está apagado, salta a DIS
    BRA PRE_2                 ; Si está encendido, continúa con PRE_2
PRE_2:                         ; Etiqueta para verificar el siguiente bit
    BTFSC PORTA,2             ; Verifica si el bit 2 del puerto A está limpio
    BRA DIS                   ; Si está limpio, salta a DIS
    BRA PRE_3                 ; Si está encendido, continúa con PRE_3
PRE_3:                         ; Etiqueta para verificar el último bit
    BTFSS PORTA,3             ; Verifica si el bit 3 del puerto A está encendido
    BRA DIS                   ; Si está apagado, salta a DIS
    BRA RE                    ; Si está encendido, salta a RE
DIS:                           ; Etiqueta para indicar que ningún bit está encendido
    MOVLW 0x44               ; Carga el valor hexadecimal 44 en W
    MOVWF PORTB               ; Escribe el valor de W en el puerto B
    BRA PRE_0                 ; Salta de nuevo a PRE_0 para reiniciar el proceso
RE:                           ; Etiqueta para indicar que todos los bits están encendidos
    MOVLW 0X69                ; Carga el valor hexadecimal 69 en W
    MOVWF PORTB               ; Escribe el valor de W en el puerto B
    BRA PRE_0                 ; Salta de nuevo a PRE_0 para reiniciar el proceso
    END                           ; Fin del programa



