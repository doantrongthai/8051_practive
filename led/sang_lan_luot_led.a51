led_data equ p2
	org 00h
	main:
		mov a, #0x00
		setb c
	loop:
		rlc a
		cpl a
		mov led_data, a
		cpl a
		lcall delay_500ms
		sjmp loop
	delay_500ms:
		mov 50h, #200
	loop2:
		mov 51h, #250
		djnz 51h, $
		djnz 50h, loop2
	ret
end