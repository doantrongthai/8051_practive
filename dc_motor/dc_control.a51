org 00h
setb p1.0
setb p1.1
setb p1.2
main:
	jnb p1.0, dung
	jnb p1.1, thuan
	jnb p1.2, nguoc
	jmp main
thuan:
	setb p2.1
	clr p2.0
nguoc:
	setb p2.0
	clr p2.1
dung:
	clr p2.0
	clr p2.1
	jmp main
end