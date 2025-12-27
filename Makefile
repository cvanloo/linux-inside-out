VMLINUZ:=vmlinuz-linux-lts

.PHONY: default run

default: run

init/init: init/main.go
	(cd init && go build -o init .)

rootfs/init: init/init
	cp init/init rootfs/init

initramfs.img: rootfs/init
	(cd rootfs && find . | cpio -H newc -o ) > initramfs.img

run: initramfs.img
	@printf "In QEMU, press C-A X to terminate\n"
	@printf "press enter to continue...\n"
	@read -r
	qemu-system-x86_64 -m 256M -kernel $(VMLINUZ) -initrd initramfs.img -append "console=ttyS0 rdinit=/init" -nographic
