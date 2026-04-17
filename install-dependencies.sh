#!/bin/sh

# Download bitbake for openembedded and/or Yocto
git clone https://git.openembedded.org/bitbake

# Config for newest poky (build tool for the Yocto project) with arm64 architecture
./bitbake/bin/bitbake-setup init --non-interactive poky-master poky distro/poky machine/genericarm64

# Layer downloads
git clone git://git.yoctoproject.org/meta-raspberrypi.git
git clone git://git.openembedded.org/meta-openembedded

# Add layers for raspberry pi configuration
cd ./bitbake-builds/poky-master/build
../../../bitbake/bin/bitbake-layers add-layer ../../../meta-raspberrypi
../../../bitbake/bin/bitbake-layers add-layer ../../../meta-openembedded/meta-oe
../../../bitbake/bin/bitbake-layers add-layer ../../../meta-openembedded/meta-python
../../../bitbake/bin/bitbake-layers add-layer ../../../meta-openembedded/meta-networking

# Enable password-less root login
../../../bitbake-config-build enable-fragment core/yocto/root-login-with-empty-password

# Accept Synaptics license killswitch
rm ./conf/local.conf
echo '\nLICENSE_FLAGS_ACCEPTED = "synaptics-killswitch"' >> ./conf/local.conf

