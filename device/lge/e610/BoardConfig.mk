include device/lge/msm7x27a-common/BoardConfigCommon.mk

-include vendor/lge/e610/BoardConfigVendor.mk
TARGET_BOOTLOADER_BOARD_NAME := e610
BOARD_KERNEL_CMDLINE := androidboot.hardware=m4 androidboot.selinux=permissive androidboot.emmc=true audit=0 cgroup_disable=memory panic=1
TARGET_KERNEL_CONFIG := cyanogenmod_m4_nonfc_defconfig
TARGET_RECOVERY_FSTAB := device/lge/e610/rootdir/root/fstab.m4
TARGET_OTA_ASSERT_DEVICE := E610,e610,E612,e612,E617,e617,m4

# Bluetooth
BOARD_BLUETOOTH_BDROID_BUILDCFG_INCLUDE_DIR := device/lge/e610/bluetooth

# Real eMMC partition sizes (verified from /proc/partitions on LG-E610)
BOARD_BOOTIMAGE_PARTITION_SIZE := 8388608
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 8388608
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 639631360
BOARD_CACHEIMAGE_PARTITION_SIZE := 104857600
BOARD_CACHEIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_USERDATAIMAGE_PARTITION_SIZE := 2890924032

# Custom TWRP 3.x (with proper e610 codename + F2FS support, LZMA ramdisk for 8MB /recovery)
RECOVERY_VARIANT := twrp
LZMA_RAMDISK_TARGETS := recovery
TW_THEME := portrait_mdpi
DEVICE_RESOLUTION := 320x480
RECOVERY_GRAPHICS_USE_LINELENGTH := true
TARGET_RECOVERY_PIXEL_FORMAT := "RGB_565"
BOARD_HAS_NO_SELECT_BUTTON := true
BOARD_HAS_NO_MISC_PARTITION := true
BOARD_SUPPRESS_SECURE_ERASE := true
TW_BRIGHTNESS_PATH := "/sys/class/leds/lcd-backlight/brightness"
TW_MAX_BRIGHTNESS := 255
TW_DEFAULT_BRIGHTNESS := 160
TW_NO_SCREEN_BLANK := true
TW_EXCLUDE_SUPERSU := true
TW_EXCLUDE_ENCRYPTED_BACKUPS := true
TW_INCLUDE_CRYPTO := false
TW_NO_EXFAT := true
TW_NO_EXFAT_FUSE := true
TW_INCLUDE_F2FS := true
TW_USE_TOOLBOX := true
RECOVERY_SDCARD_ON_DATA := true
BOARD_RECOVERY_IMAGE_PREPARE = sed -i -e 's/^ro\.adb\.secure=1/ro.adb.secure=0/' -e 's/^ro\.secure=1/ro.secure=0/' $(TARGET_RECOVERY_ROOT_OUT)/default.prop
