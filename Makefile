CC=arm-none-eabi-gcc
OBJCOPY=arm-none-eabi-objcopy
CFLAGS=-mcpu=cortex-a9 -marm -O2 -nostdlib -nostartfiles -ffreestanding -Wall
LDFLAGS=-T linker.ld

.PHONY: all clean run

all: kernel.img

kernel.elf: src/start.S src/main.c linker.ld
	$(CC) $(CFLAGS) -c src/start.S -o start.o
	$(CC) $(CFLAGS) -c src/main.c -o main.o
	$(CC) $(CFLAGS) start.o main.o $(LDFLAGS) -o kernel.elf
	$(OBJCOPY) -O binary kernel.elf kernel.img

kernel.img: kernel.elf
	@echo "built $@"

run: kernel.img
	qemu-system-arm -M vexpress-a9 -m 256M -kernel kernel.img -serial stdio -semihosting

clean:
	rm -f *.o *.elf *.img
