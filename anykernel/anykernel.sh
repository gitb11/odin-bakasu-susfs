### AnyKernel3 Ramdisk Mod Script for Xiaomi Mi MIX 4 (odin)
## crDroid 13 (Android 17) - Linux 5.4.302 - BakaSU v4.2.0-rc3 + SUSFS v2.1.0

### AnyKernel setup
properties() { '
kernel.string=Odin 5.4.302 BakaSU v4.2.0-rc3 + SUSFS v2.1.0 (crDroid 13)
do.devicecheck=1
do.modules=0
do.systemless=0
do.cleanup=1
do.cleanuponabort=0
device.name1=odin
device.name2=MIX4
device.name3=Mi MIX 4
device.name4=
device.name5=
supported.versions=
supported.patchlevels=
supported.vendorpatchlevels=
'; } # end properties

### AnyKernel install
# Mi MIX 4 (odin) uses A/B slots and Android boot image header v3.
# Only replace the raw kernel Image inside the active slot boot partition,
# keeping ramdisk, os_version, patch_level, and vendor_boot untouched.
BLOCK=boot;
IS_SLOT_DEVICE=1;
RAMDISK_COMPRESSION=auto;
PATCH_VBMETA_FLAG=auto;

# import functions/variables and setup patching (DO NOT REMOVE)
. tools/ak3-core.sh;

# Use split_boot + flash_boot to swap ONLY the kernel Image without touching ramdisk
split_boot;
flash_boot;
## end boot install
