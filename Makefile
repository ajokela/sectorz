.PHONY: all clean size

ASM = z80asm

all: sectorz.bin

sectorz.bin: sectorz.asm
	$(ASM) -o $@ $<

size: sectorz.bin
	@wc -c < sectorz.bin | xargs printf "Binary size: %d bytes\n"

listing: sectorz.asm
	$(ASM) -l -o sectorz.bin $<

clean:
	rm -f sectorz.bin sectorz.lst
