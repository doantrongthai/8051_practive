org 00h
	mov dptr, #maled
reset:
	mov r0,#0
main:
	mov a,r0
	mov b,#10
	div ab
	movc a,@a+dptr
	mov p0,a
	mov a,b
	movc a,@a+dptr
	mov p2,a
	call delay
	inc r0
	cjne r0,#100, main
	jmp reset
delay:
	mov r1,#2
delay1:
	mov r2,#255
delay2:
	mov r3,#255
	djnz r3,$
	djnz r2,delay2
	djnz r1,delay1
ret
maled:
	db 0c0h,0f9h,0a4h,0b0h,99h,92h,82h,0f8h,80h,90h
end