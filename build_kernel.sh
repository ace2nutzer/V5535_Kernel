#!/bin/bash

set -e
trap 'echo; echo FAILED; echo' ERR

# Returns 1 for HDD (rotational), 0 for SSD/NVMe (non-rotational)
HDD=$(cat /sys/block/$(lsblk -no pkname $(df --output=source . | tail -1))/queue/rotational 2>/dev/null || echo 0)
N=$(($(nproc) + HDD))

# delete old kernel packages
if [ -f ../linux-headers* ] ; then
	rm ../linux-headers*
fi

if [ -f ../linux-image* ] ; then
	rm ../linux-image*
fi

if [ -f ../linux-libc* ] ; then
	rm ../linux-libc*
fi

# build debian packages
make -j$N v5535_defconfig
make -j$N $@ bindeb-pkg

# cleanup
if [ -f ../linux-upstream* ] ; then
	rm ../linux-upstream*
fi

echo
echo DONE
echo
