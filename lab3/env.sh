#!/bin/bash
export LAB3_HOME=$HOME/lab3

export TOOLCHAIN=$LAB3_HOME/repos/toolchains/gcc-arm-8.3-2019.03-x86_64-arm-linux-gnueabihf
export PATH=$TOOLCHAIN/bin:$PATH
export CROSS_COMPILE=arm-linux-gnueabihf-
export UBOOT_SRC=$LAB3_HOME/repos/u-boot
export KERNEL_SRC=$LAB3_HOME/repos/linux-stable
export BUSYBOX_SRC=$LAB3_HOME/repos/busybox
export OUTPUTS=$LAB3_HOME/outputs
export UBOOT_OUT=$OUTPUTS/uboot
export KERNEL_OUT=$OUTPUTS/kernel
export ROOTFS_OUT=$OUTPUTS/rootfs
export ARCH=arm
export PLATFORM=vexpress
export BOARD=vexpress-v2p-ca9
mkdir -p $OUTPUTS $UBOOT_OUT $KERNEL_OUT $ROOTFS_OUT

