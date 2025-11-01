DATA SEGMENT
	MSG1 DB "Enter first number: $"
	MSG2 DB 0AH, 0DH, "Enter second number: $"
	MSGR DB 0AH, 0DH, "Sum = $"
	NUM_BUF DB 6 DUP(0)
	NUM1 DW 0
	NUM2 DW 0
	NUM DW 0
DATA ENDS

CODE SEGMENT
ASSUME CS: CODE, DS: DATA
START:
	MOV AX, DATA
	MOV DS, AX

	LEA DX, MSG1
	CALL PRINT_STR
	
	CALL READ_NUM16
	MOV NUM1, AX

	LEA DX, MSG2
	CALL PRINT_STR
	
	CALL READ_NUM16
	MOV NUM2, AX

	MOV AX, NUM1
	ADD AX, NUM2
	MOV NUM, AX
	
	LEA DX, MSGR
	CALL PRINT_STR

	MOV AX, NUM
	CALL PRINT_NUM16

	MOV AH, 4CH
	INT 21H

	;------------------------------

	PRINT_STR PROC
		MOV AH, 09H
		INT 21H
		RET
	PRINT_STR ENDP

	;------------------------------

	READ_NUM16 PROC
		XOR AX, AX
		MOV NUM, 0000H
		
		.read_loop:
			MOV AH, 01H
			INT 21H
			CMP AL, 13
			JE .done_input
			
			CMP AL, '0'
			JB .read_loop

			CMP AL, '9'
			JA .read_loop

			SUB AL, '0'

			MOV BL, AL
			MOV AX, NUM
			
			XOR DX, DX
			MOV CX, 10
			MUL CX

			ADD AX, BX
			MOV NUM, AX
			
			JMP .read_loop
	
		.done_input:
			MOV AX, NUM
			RET
	READ_NUM16 ENDP

	PRINT_NUM16 PROC
		MOV CX, 0
		MOV BX, 10
		LEA SI, NUM_BUF+5
		XOR DX, DX
	
		.print_loop:
			DIV BX
			ADD DL, '0'
			MOV [SI], DL
			DEC SI
			INC CX
			XOR DX, DX
			CMP AX, 0
			JNE .print_loop
		
		INC SI
		.print_digits:
			MOV DL, [SI]
			MOV AH, 02H
			INT 21H
			INC SI
			LOOP .print_digits
		RET
	PRINT_NUM16 ENDP
CODE ENDS
END START