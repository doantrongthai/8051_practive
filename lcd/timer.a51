org 00h

MAIN:
	MOV TMOD,#01h
LOOP:
	CPL P3.0
	ACALL DELAY500MS
	JMP LOOP
DELAY500MS:
	MOV R0,#10
DELAY50MS:
	MOV TH0,#HIGH(-50000)
	MOV TL0,#LOW(-50000); doi voi chu ky may 1uS, 1 gia tri timer = 1uS
	SETB TR0; timer hoat dong
	JNB TF0,$; doi den khi timer tran
	CLR TR0
	CLR TF0
	DJNZ R0,DELAY50MS
RET
END