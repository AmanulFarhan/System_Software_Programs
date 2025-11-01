DATA SEGMENT
	BUF_LEN EQU 21
	INPUT DB BUF_LEN-1
	      DB 0
	      DB BUF_LEN-1 DUP(0)

	MSG_PROMPT DB 0DH, 0AH, "Enter a string: $"
	MSG_RESULT DB 0DH, 0AH, "Number of vowels: $"

	NUM_BUF DB 6 DUP(0)
DATA ENDS

CODE SEGMENT
ASSUME CS: CODE, DS: DATA
START:
	MOV AX, DATA
	MOV DS, AX

	LEA DX, MSG_PROMPT
	CALL PRINT_STR

	LEA DX, INPUT
	MOV AH, 0AH
	INT 21H

	MOV CL, [INPUT+1]
	CMP CX, 0
	JE .print_result
	LEA SI, INPUT+2
	XOR BX, BX

	.check_loop:
		CMP CX, 0
		JE .print_result
		MOV AL, [SI]
		CMP AL, 'A'
		JB .check_next
		CMP AL, 'Z'
		JA .check_lower
		ADD AL, 20H

	.check_lower:
		CMP AL, 'a'
		JE .INC_VOWEL
		CMP AL, 'e'
		JE .INC_VOWEL
		CMP AL, 'i'
		JE .INC_VOWEL
		CMP AL, 'o'
		JE .INC_VOWEL
		CMP AL, 'u'
		JE .INC_VOWEL
		
	.check_next:
		INC SI
		DEC CX
		JMP .check_loop

	.inc_vowel:
		INC BX
		JMP .check_next

	.print_result:
		LEA DX, MSG_RESULT
		CALL PRINT_STR

		MOV AX, BX
		CALL PRINT_NUM16

		MOV AH, 4CH
		INT 21H

	PRINT_STR PROC
		MOV AH, 09H
		INT 21H
		RET
	PRINT_STR ENDP

	PRINT_NUM16 PROC
		MOV CX, 0
		LEA SI, NUM_BUF+5
		MOV BX, 10
		XOR DX, DX		

		.print_loop:
			DIV BX
			ADD DL, '0'
			MOV [SI], DL
			DEC SI
			INC CX
			XOR DX, DX
			CMP AL, 0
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
			
			
			