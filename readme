make
lsusb ( VBox Devices-> USB) select STLink
openocd -f interface/stlink-v2-1.cfg -f target/stm32f4x.cfg -c "program build/led.elf verify reset exit"

