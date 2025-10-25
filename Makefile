all: monogram clear blue initial

monogram: lights.o monogram.o
	ld lights.o monogram.o -o monogram
clear: lights.o clear.o
	ld lights.o clear.o -o clear
blue: lights.o blue.o
	ld lights.o blue.o -o blue
lights.o: lights.s
	as -g lights.s -o lights.o
monogram.o: monogram.s
	as -g monogram.s -o monogram.o
clear.o: clear.s
	as -g clear.s -o clear.o
clean:
	rm -f *.o monogram clear
