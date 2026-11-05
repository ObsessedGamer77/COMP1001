; A simple template for assembly programs.
.386  ; Specify instruction set
.model flat, stdcall  ; Flat memory model, std. calling convention
.stack 4096 ; Reserve stack space
ExitProcess PROTO, dwExitCode: DWORD  ; Exit process prototype

.data
	myArray BYTE 10, 20, 30, 40			; Declare an array of BYTEs with 4 elements
	multiplier BYTE 3					; Declare a BYTE variable 3
	divisor BYTE 2						; Declare a BYTE variable 2

.code
main PROC
	mov al, [myArray + 1]				; Load the second element of the array into AL
	mul multiplier						; Multiply AL by the multiplier
	div divisor							; Divide AL by the divisor
	mov [myArray + 3], al				; Store the result into the last element of the array


	INVOKE ExitProcess, 0 ; call exit function
  
main ENDP ; exit main procedure
END main  ; stop assembling