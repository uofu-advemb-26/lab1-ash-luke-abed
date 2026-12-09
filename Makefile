# RULE: whole block
# target: hello.txt
# recipe: block after first colon
PICO_TOOLCHAIN_PATH?=~/.pico-sdk/toolchain/13_2_Rel1
CPP?=${PICO_TOOLCHAIN_PATH}/bin/arm-none-eabi-cpp

CC?=$(PICO_TOOLCHAIN_PATH)/bin/arm-none-eabi-gcc
AS?=$(PICO_TOOLCHAIN_PATH)/bin/arm-none-eabi-as

LD?=$(PICO_TOOLCHAIN_PATH)/bin/arm-none-eabi-ld
SRC=main.c second.c
OBJS=$(patsubst %.c,%.o,$(SRC))


.PHONY: clean all

all: firmware.elf

clean:
	rm -rf ./*.o ./*.i ./*.s ./firmware.elf ./hello.txt

hello.txt:
	echo "hello world!" > hello.txt


%.i: %.c
	$(CPP) $@ > $<

%.s: %.i
	$(CC) -S $<

%.o: %.s
	$(AS) $< -o $@

firmware.elf: $(OBJS)
	$(LD) -o $@ $^

