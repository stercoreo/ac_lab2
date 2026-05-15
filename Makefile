SDK_PREFIX ?= arm-none-eabi-
CC       = $(SDK_PREFIX)gcc
OBJCOPY  = $(SDK_PREFIX)objcopy
SIZE     = $(SDK_PREFIX)size

QEMU     = $(HOME)/opt/xPacks/qemu-arm/xpack-qemu-arm-7.2.0-1/bin/qemu-system-gnuarmeclipse
BOARD   ?= STM32F4-Discovery
MCU      = STM32F407VG
TARGET   = firmware
CPU      = cortex-m4
TCP_ADDR = 1234

CFLAGS  = -x assembler-with-cpp -c -O0 -g3 -mcpu=$(CPU) -Wall
LDFLAGS = -mcpu=$(CPU) -Wall --specs=nosys.specs -nostdlib -lgcc -T lscript.ld

SRCS = start.S lab2.S
OBJS = $(SRCS:.S=.o)

all: $(TARGET).bin

%.o: %.S
	$(CC) $(CFLAGS) $< -o $@

$(TARGET).elf: $(OBJS)
	$(CC) $(LDFLAGS) $^ -o $@

$(TARGET).bin: $(TARGET).elf
	$(OBJCOPY) -O binary -F elf32-littlearm $< $@
	$(SIZE) $<

qemu:
	SDL_RENDER_DRIVER=software LIBGL_ALWAYS_SOFTWARE=1 \
	$(QEMU) --verbose --verbose --board $(BOARD) --mcu $(MCU) \
	-d unimp,guest_errors --image $(TARGET).bin \
	--semihosting-config enable=on,target=native \
	-gdb tcp::$(TCP_ADDR) -S

clean:
	rm -f *.o *.elf *.bin

.PHONY: all qemu clean
