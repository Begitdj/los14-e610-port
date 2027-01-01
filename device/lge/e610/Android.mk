ifeq ($(TARGET_BOOTLOADER_BOARD_NAME),e610)
include device/lge/e610/recovery/Android.mk
include device/lge/msm7x27a-common/liblight/Android.mk
include device/lge/msm7x27a-common/libbt-vendor/Android.mk
include device/lge/msm7x27a-common/power/Android.mk
include device/lge/msm7x27a-common/audio/Android.mk
include device/lge/msm7x27a-common/camera/Android.mk
endif
