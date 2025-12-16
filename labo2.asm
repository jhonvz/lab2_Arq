TITLE "Labo2"
.MODEL SMALL
.STACK 64

;'Laboratorio 2: Manejo de cadenas, teclado y entradas del usuario'

.DATA
MESS  DB   '*-----------------------------------------*',0DH,0AH,
      DB   '|                 AHORCADO                |',0DH,0AH,
      DB   '*-----------------------------------------*',0DH,0AH,
      DB   '| El juego consiste en adivinar palabras  |',0DH,0AH,
      DB   '| de 5 letras. Debe ingresar una letra a  |',0DH,0AH,
      DB   '| la vez. Tiene 5 intentos por palabra y  |',0DH,0AH,
      DB   '| son 5 palabras en total Al terminar     |',0DH,0AH,
      DB   '| obtendra su punteo final o puede        |',0DH,0AH,
      DB   '| presionar alt+x para salir y ver sus    |',0DH,0AH,
      DB   '| puntos. El valor maximo es 250.         |',0DH,0AH,
      DB   '*-----------------------------------------*',0DH,0AH,24H
MESS1 DB   'Ingrese la letra con la que quiere adivinar',0DH,0AH,24H
VIVO  DB   '       ',0DH,0AH,
      DB   '  \o/  ',0DH,0AH,
      DB   '   |   ',0DH,0AH,
      DB   '  / \  ',0DH,0AH,
      DB   '-------',0DH,0AH,24H
MEN1  DB   '   ----',0DH,0AH, '$'
MEN2  DB   '   |   ',0DH,0AH,'$'
MEN3  DB   '   o   ',0DH,0AH,'$'
MEN4  DB   '  /|  ',0DH,0AH,'$'
MEN5  DB   '  /|\  ',0DH,0AH,'$'
MEN6  DB   '  / \  ',0DH,0AH,'$'
MEN7  DB   '    \  ',0DH,0AH,
MEN8  DB   '-------',0DH,0AH,24H      
WORDS DB   'piton','pasto','audio','opaco','plano'
UWORD DB 5 DUP(' '), '$'
WORDA DB   '*****'
ESTA  DB 'SI ESTA LA LETRA',0DH,0AH,24H      
NOESTA DB 'NO ESTA LA LETRA',0DH,0AH,24H      
FALLIDO DB 'MALA! SIGUIENTE PALABRA',0DH,0AH,24H

.CODE
MAIN	PROC FAR
BEGIN:  
		MOV AX,@DATA ;Mover direccion DSEG a AX
        MOV DS,AX ;Mover direccion de DSEG a DS
		MOV ES, AX
INPUT: ;Se solicita al usuario que ingrese un caracter, si es cualquiera menos alt+x se despliega
		;si es alt+x sale del programa
		;Opción de salida del programa
		
		LEA DX, MESS ;Despliega el mensaje deseado
		CALL OUTPUT
		MOV BX, 0
		
INTRO:
		LEA DX, MESS1 ;Despliega el mensaje deseado
		CALL OUTPUT
		MOV AH, 10H  ;Ingreso del caracter
		INT 16H
		MOV CX, 5
		

VERIFICA1:

		;CMP AX, 2D00H
		;JE EXIT
		LEA DI, WORDS
		REPNE SCASB ;Compara los valores en ambas direcciones y si son iguales suma 1 a SI y DI y lo vuelve a hacer CX veces
		JNE NOHAY ;Si al final la bandera de igual es 1 es que toda la cadena era igual 
		LEA DX, ESTA ;Mover a dx el mensaje de que no se encontro
		CALL OUTPUT
		JMP INTRO



;VERIFICA2:
;		LEA DI, [WORDS+5]
;		REPNE SCASB ;Compara los valores en ambas direcciones y si son iguales suma 1 a SI y DI y lo vuelve a hacer CX veces
;		JNE NOHAY ;Si al final la bandera de igual es 1 es que toda la cadena era igual 
;		LEA DX, ESTA ;Mover a dx el mensaje de que no se encontro
;		CALL OUTPUT
;		JMP INTRO
	
		CMP AH, 20H   ;Comparacion con el scancode code de la d
		JNE NOEXIT
		CMP AL, 00H   ;Comparacion con el asci de alt+d
		JE EXIT
		
NOEXIT: ;Se escribe el caracter en x y se regresa a INPUT
		MOV DL, AL
		CALL OUTSINGLE
		MOV DL, 0AH
		CALL OUTSINGLE
		JMP INPUT
EXIT:   ;Salir del programa
		MOV AH,4CH
           INT 21H
NOHAY:
		INC BX
		CALL MALAS
		JMP INTRO


MAIN	ENDP

;Escribe el mensaje al que apunta DX
OUTPUT PROC NEAR
	PUSH AX
	MOV AH, 09H
	INT 21H
	POP AX
	RET
OUTPUT ENDP
;Despliega un caracter almacenado en DL
OUTSINGLE PROC NEAR
	PUSH AX
	MOV AH,2H
	INT 21H
	POP AX
	RET
OUTSINGLE ENDP

MALAS PROC NEAR
	PUSH AX
	CMP BX, 1
	JE INTENTO1
	CMP BX, 2
	JE INTENTO2
	CMP BX, 3
	JE INTENTO3
	CMP BX, 4
	JE INTENTO4
	CMP BX, 5
	JE INTENTO5	
	
	INTENTO1:
	LEA DX, MEN1
	CALL OUTPUT
	LEA DX, MEN2
	CALL OUTPUT
	LEA DX, MEN3
	CALL OUTPUT
	JMP REGRESO
	
	INTENTO2:
	LEA DX, MEN1
	CALL OUTPUT
	LEA DX, MEN2
	CALL OUTPUT
	LEA DX, MEN3
	CALL OUTPUT
	LEA DX, MEN4
	CALL OUTPUT
	JMP REGRESO
	
	
	INTENTO3:
	LEA DX, MEN1
	CALL OUTPUT
	LEA DX, MEN2
	CALL OUTPUT
	LEA DX, MEN3
	CALL OUTPUT
	LEA DX, MEN5
	CALL OUTPUT
	JMP REGRESO
	
	INTENTO4:
	LEA DX, MEN1
	CALL OUTPUT
	LEA DX, MEN2
	CALL OUTPUT
	LEA DX, MEN3
	CALL OUTPUT
	LEA DX, MEN5
	CALL OUTPUT
	LEA DX, MEN7
	CALL OUTPUT
	JMP REGRESO
	
	
	INTENTO5:
	LEA DX, MEN1
	CALL OUTPUT
	LEA DX, MEN2
	CALL OUTPUT
	LEA DX, MEN3
	CALL OUTPUT
	LEA DX, MEN5
	CALL OUTPUT
	LEA DX, MEN6
	CALL OUTPUT
	LEA DX, MEN8
	CALL OUTPUT
	LEA DX, FALLIDO
	CALL OUTPUT
	MOV BX, 0
	
	REGRESO:
	POP AX
	RET

        END  MAIN

