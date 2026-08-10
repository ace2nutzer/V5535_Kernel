#!/bin/bash

set -e
trap 'echo; echo FAILED; echo' ERR

N=$(nproc)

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
