# RULE: whole block
# target: hello.txt
# recipe: block after first colon
hello.txt:
	echo "hello world!" > hello.txt

PICO_TOOLCHAIN_PATH?=~/.pico-sdk/toolchain/13_2_Rel1
CPP?=${PICO_TOOLCHAIN_PATH}/bin/arm-none-eabi-cpp

CC?=$(PICO_TOOLCHAIN_PATH)/bin/arm-none-eabi-gcc
AS?=$(PICO_TOOLCHAIN_PATH)/bin/arm-none-eabi-as

%.i: %.c
	$(CPP) $@ > $<

%.s: %.i
	$(CC) -S $<

%.o: %.s
	$(AS) $< -o $@

