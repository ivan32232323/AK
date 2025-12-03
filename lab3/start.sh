#!/bin/bash
set -e
source ~/lab3/env.sh
UBOOT_IMG=$UBOOT_OUT/u-boot.img
MLO_IMG=$UBOOT_OUT/MLO
KERNEL_IMG=$KERNEL_OUT/zImage
DTB_IMG=$KERNEL_OUT/vexpress-v2p-ca9.dtb
ROOTFS_IMG=$ROOTFS_OUT/rootfs.cpio.gz
for f in "$UBOOT_IMG" "$KERNEL_IMG" "$DTB_IMG" "$ROOTFS_IMG"; do
    if [ ! -f "$f" ]; then
        exit 1
    fi
done

qemu-system-arm \
    -M vexpress-a9 \
    -m 512M \
    -kernel "$KERNEL_IMG" \
    -dtb "$DTB_IMG" \
    -initrd "$ROOTFS_IMG" \
    -append "console=ttyAMA0 root=/dev/ram rdinit=/sbin/init" \
    -serial mon:stdio \
    -display none \
    -nographic

