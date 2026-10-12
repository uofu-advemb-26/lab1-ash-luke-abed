PICO_TOOLCHAIN_PATH?=~/.pico-sdk/toolchain/13_2_Rel1
# CPP=$(PICO_TOOLCHAIN_PATH)/bin/arm-none-eabi-cpp
CPP = arm-none-eabi-cpp
CC = arm-none-eabi-gcc
AS = arm-none-eabi-as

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
	rm -f main.i hello.txt

.PHONY: clean