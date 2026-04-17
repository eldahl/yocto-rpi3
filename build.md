cd bitbake-builds/poky-master/build
MACHINE=raspberrypi3 bitbake core-image-base

cd bitbake-builds/poky-master/build/tmp/deploy/images/raspberrypi3
sudo bmaptool copy core-image-base-raspberrypi3.rootfs.wic.bz2 --bmap  core-image-base-raspberrypi3.rootfs.wic.bmap /dev/sdd
