#!/bin/bash

# Returns 1 for HDD (rotational), 0 for SSD/NVMe (non-rotational)
HDD=$(cat /sys/block/$(lsblk -no pkname $(df --output=source . | tail -1))/queue/rotational 2>/dev/null || echo 0)
N=$(($(nproc) + HDD))

make -j $N clean
make -j $N mrproper
