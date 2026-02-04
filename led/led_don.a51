led bit p2.0; dinh nghia led tai chan p2.0
org 00H
main:
	clr led; bat led
	lcall delay_500ms; ham delay 500ms
	setb led; tat led
	lcall delay_500ms
	sjmp main
delay_500ms:
	mov 50H, #200
loop:
	mov 51H, #250
	djnz 51H, $
	djnz 50H, loop
	ret
end