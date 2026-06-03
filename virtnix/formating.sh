#!/usr/bin/env bash
lsblk && mkfs.fat -F 32 -n vm_boot /dev/vda1 && mkswap -L vm_swap /dev/vda2 && mkfs.btrfs -L vm_nixos /dev/vda3 && lsblk
