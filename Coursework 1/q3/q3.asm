; A simple template for assembly programs.
.386  ; Specify instruction set
.model flat, stdcall  ; Flat memory model, std. calling convention
.stack 4096 ; Reserve stack space
ExitProcess PROTO, dwExitCode: DWORD  ; Exit process prototype

.data
	arrayA BYTE 2, 2, 3, 1, 7, 5, 0, 8, 9, 2	; Declare BYTE arrayA with 10 elements
	arrayB BYTE ?, ?, ?, ?, ?, ?, ?, ?, ?, ?	; Declare BYTE arrayB with 10 unknown elements
	arrayC BYTE 1, 3, 2, 5, 4, 6, 0, 4, 5, 8	; Declare BYTE arrayC with 10 elements
	multiplier BYTE 2							; Declare BYTE variable with value 2
	divider BYTE 3								; Declare BYTE variable with value 3


.code
main PROC
	mov esi, 0									; Ensure counter register is 0

	nextNum:									; start of loop

	; arrayA[i] + 1
	mov bl, [arrayA + esi]						; load arrayA[i] into register bl
	inc bl										; increment bl by 1

	; arrayC[i] * 2 + 1
	mov al, [arrayC + esi]						; load arrayC[i] into register al
	mul multiplier								; multiply al by the multiplier (2)
	inc al										; increment al by 1
	mov bh, al									; move the result to bh

	; (arrayA[i] + arrayC[i]) / 3
	mov al, [arrayA + esi]						; load arrayA[i] into register al
	mov ah, [arrayC + esi]						; load arrayC[i] into register ah
	add al, ah									; add the two values together
	div divider									; divide the sum by the divider (3), result in al

	; sum of the three calculations, store into arrayB[i]
	add bl, bh									; add bh to bl
	add bl, al									; add al to bl
	mov [arrayB + esi], bl						; store the result in arrayB[i]

	; increment counter and check loop condition
	inc esi										; increment the counter register
	cmp esi, 10									; compare counter register to 10
	jl nextNum									; loop back to nextNum if counter is less than 10

	INVOKE ExitProcess, 0 ; call exit function
  
main ENDP ; exit main procedure
END main  ; stop assembling