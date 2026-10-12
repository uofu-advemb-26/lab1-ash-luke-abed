PICO_TOOLCHAIN_PATH?=~/.pico-sdk/toolchain/13_2_Rel1
# CPP=$(PICO_TOOLCHAIN_PATH)/bin/arm-none-eabi-cpp
CPP=arm-none-eabi-cpp
CC=arm-none-eabi-gcc
AS=arm-none-eabi-as
LD=arm-none-eabi-ld
SRC=main.c second.c
OBJS=$(patsubst %.c,%.o,$(SRC))

all: firmware.elf

firmware.elf: $(OBJS)
	$(LD) -o $@ $^

all: firmware.elf


hello.txt: Makefile
	echo "Hello world!" > hello.txt

# main.i: main.c
# 	$(CPP) main.c > main.i

# main.s: main.i
# 	$(CC) -S main.i

# main.o: main.s
# 	$(AS) main.s -o main.o

%.i: %.c
	$(CPP) $< > $@

%.s: %.i
	$(CC) -S $<

%.o: %.s
	$(AS) $< -o $@

clean:
	rm -f hello.txt main.i main.s main.o second.i second.s second.o firmware.elf

.PHONY: clean all