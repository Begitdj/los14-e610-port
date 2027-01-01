# Dalvik/ART & low-RAM overrides MUST come before inherit-product (first property wins)
PRODUCT_PROPERTY_OVERRIDES += \
    ro.config.low_ram=true \
    dalvik.vm.heapstartsize=5m \
    dalvik.vm.heapgrowthlimit=64m \
    dalvik.vm.heapsize=128m \
    dalvik.vm.heaptargetutilization=0.80 \
    dalvik.vm.heapminfree=512k \
    dalvik.vm.heapmaxfree=2m \
    dalvik.vm.dex2oat-Xms=32m \
    dalvik.vm.dex2oat-Xmx=192m \
    dalvik.vm.dex2oat-threads=1 \
    dalvik.vm.boot-dex2oat-threads=1 \
    dalvik.vm.image-dex2oat-threads=1 \
    dalvik.vm.usejit=true \
    dalvik.vm.usejitprofiles=true \
    pm.dexopt.boot=verify-profile \
    pm.dexopt.first-boot=interpret-only \
    pm.dexopt.install=speed-profile \
    pm.dexopt.bg-dexopt=speed \
    pm.dexopt.shared=speed

$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, vendor/cm/config/common_mini_phone.mk)
$(call inherit-product, vendor/lge/msm7x27a-common/msm7x27a-common-vendor.mk)
$(call inherit-product, vendor/lge/e610/e610-vendor.mk)

DEVICE_PACKAGE_OVERLAYS += \
    device/lge/e610/overlay \
    device/lge/msm7x27a-common/overlay

PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := mdpi

# Rootdir, fstab, audio/media config
PRODUCT_COPY_FILES += \
    device/lge/e610/rootdir/root/fstab.m4:root/fstab.m4 \
    device/lge/e610/rootdir/root/init.m4.rc:root/init.m4.rc \
    device/lge/e610/rootdir/root/ueventd.m4.rc:root/ueventd.m4.rc \
    device/lge/msm7x27a-common/rootdir/root/init.lge-shared.rc:root/init.lge-shared.rc \
    device/lge/msm7x27a-common/rootdir/root/init.lge.usb.rc:root/init.lge.usb.rc \
    device/lge/msm7x27a-common/recovery/root/sbin/postrecoveryboot.sh:recovery/root/sbin/postrecoveryboot.sh \
    device/lge/msm7x27a-common/rootdir/system/etc/audio_policy.conf:system/etc/audio_policy.conf \
    device/lge/msm7x27a-common/rootdir/system/etc/AudioFilter.csv:system/etc/AudioFilter.csv \
    device/lge/msm7x27a-common/rootdir/system/etc/media_codecs.xml:system/etc/media_codecs.xml \
    device/lge/msm7x27a-common/rootdir/system/etc/media_profiles.xml:system/etc/media_profiles.xml \
    frameworks/av/media/libstagefright/data/media_codecs_google_audio.xml:system/etc/media_codecs_google_audio.xml \
    frameworks/av/media/libstagefright/data/media_codecs_google_telephony.xml:system/etc/media_codecs_google_telephony.xml \
    frameworks/av/media/libstagefright/data/media_codecs_google_video_le.xml:system/etc/media_codecs_google_video_le.xml

# Full hardware permissions (Phone/GSM, Wi-Fi, BT, Camera, GPS, Sensors, USB)
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/handheld_core_hardware.xml:system/etc/permissions/handheld_core_hardware.xml \
    frameworks/native/data/etc/android.hardware.camera.flash-autofocus.xml:system/etc/permissions/android.hardware.camera.flash-autofocus.xml \
    frameworks/native/data/etc/android.hardware.telephony.gsm.xml:system/etc/permissions/android.hardware.telephony.gsm.xml \
    frameworks/native/data/etc/android.hardware.location.gps.xml:system/etc/permissions/android.hardware.location.gps.xml \
    frameworks/native/data/etc/android.hardware.wifi.xml:system/etc/permissions/android.hardware.wifi.xml \
    frameworks/native/data/etc/android.hardware.wifi.direct.xml:system/etc/permissions/android.hardware.wifi.direct.xml \
    frameworks/native/data/etc/android.hardware.sensor.proximity.xml:system/etc/permissions/android.hardware.sensor.proximity.xml \
    frameworks/native/data/etc/android.hardware.sensor.compass.xml:system/etc/permissions/android.hardware.sensor.compass.xml \
    frameworks/native/data/etc/android.hardware.sensor.accelerometer.xml:system/etc/permissions/android.hardware.sensor.accelerometer.xml \
    frameworks/native/data/etc/android.software.sip.voip.xml:system/etc/permissions/android.software.sip.voip.xml \
    frameworks/native/data/etc/android.hardware.usb.accessory.xml:system/etc/permissions/android.hardware.usb.accessory.xml \
    frameworks/native/data/etc/android.hardware.touchscreen.multitouch.jazzhand.xml:system/etc/permissions/android.hardware.touchscreen.multitouch.jazzhand.xml

# Keylayouts & Touchscreen IDC
PRODUCT_COPY_FILES += \
    device/lge/e610/rootdir/system/usr/idc/touch_mcs8000.idc:system/usr/idc/touch_mcs8000.idc \
    device/lge/e610/rootdir/system/usr/keylayout/m4_keypad.kl:system/usr/keylayout/m4_keypad.kl \
    device/lge/e610/rootdir/system/usr/keylayout/touch_mcs8000.kl:system/usr/keylayout/touch_mcs8000.kl \
    device/lge/msm7x27a-common/rootdir/system/usr/keylayout/7k_handset.kl:system/usr/keylayout/7k_handset.kl \
    device/lge/msm7x27a-common/rootdir/system/usr/keylayout/7x27a_kp.kl:system/usr/keylayout/7x27a_kp.kl

# Wi-Fi (WCN1314 Volans module, firmware, supplicant & SoftAP config)
PRODUCT_COPY_FILES += \
    device/lge/msm7x27a-common/wlan/wlan.ko:system/lib/modules/wlan.ko \
    device/lge/msm7x27a-common/wlan/firmware/WCN1314_qcom_wlan_nv.bin:system/etc/firmware/wlan/volans/WCN1314_qcom_wlan_nv.bin \
    device/lge/msm7x27a-common/wlan/firmware/WCN1314_qcom_fw.bin:system/etc/firmware/wlan/volans/WCN1314_qcom_fw.bin \
    device/lge/msm7x27a-common/wlan/firmware/WCN1314_cfg.dat:system/etc/firmware/wlan/volans/WCN1314_cfg.dat \
    device/lge/msm7x27a-common/wlan/firmware/WCN1314_qcom_cfg.ini:system/etc/firmware/wlan/volans/WCN1314_qcom_cfg.ini \
    device/lge/msm7x27a-common/rootdir/system/etc/wifi/wpa_supplicant.conf:system/etc/wifi/wpa_supplicant.conf \
    device/lge/msm7x27a-common/rootdir/system/etc/wifi/wpa_supplicant_overlay.conf:system/etc/wifi/wpa_supplicant_overlay.conf \
    device/lge/msm7x27a-common/rootdir/system/etc/wifi/p2p_supplicant_overlay.conf:system/etc/wifi/p2p_supplicant_overlay.conf \
    device/lge/msm7x27a-common/rootdir/system/etc/hostapd/hostapd.accept:system/etc/hostapd/hostapd.accept \
    device/lge/msm7x27a-common/rootdir/system/etc/hostapd/hostapd.deny:system/etc/hostapd/hostapd.deny \
    device/lge/msm7x27a-common/rootdir/system/etc/hostapd/hostapd_default.conf:system/etc/hostapd/hostapd_default.conf

# Adreno 200 EGL config, vendor firmware copy, and legacy libstlport
PRODUCT_COPY_FILES += \
    vendor/lge/msm7x27a-common/proprietary/etc/firmware/yamato_pm4.fw:system/vendor/firmware/yamato_pm4.fw \
    vendor/lge/msm7x27a-common/proprietary/etc/firmware/yamato_pfp.fw:system/vendor/firmware/yamato_pfp.fw \
    device/lge/msm7x27a-common/libstlport/libstlport.so:system/vendor/lib/libstlport.so \
    device/lge/msm7x27a-common/libstlport/libstlport.so:system/lib/libstlport.so \
    device/lge/msm7x27a-common/egl.cfg:system/vendor/lib/egl/egl.cfg \
    device/lge/msm7x27a-common/egl.cfg:system/lib/egl/egl.cfg

# Display HAL
PRODUCT_PACKAGES += \
    copybit.msm7x27a \
    gralloc.msm7x27a \
    hwcomposer.msm7x27a \
    memtrack.msm7x27a \
    liboverlay \
    libexternal \
    libqservice \
    libvirtual \
    libqdutils \
    libmemalloc \
    libqdMetaData

# Media / OMX HAL
PRODUCT_PACKAGES += \
    libmm-omxcore \
    libOmxCore \
    libstagefrighthw

# Audio HAL
PRODUCT_PACKAGES += \
    audio.primary.msm7x27a \
    audio.a2dp.default \
    audio.usb.default \
    audio.r_submix.default \
    libaudioutils \
    libaudioparameter \
    libaudio-resampler

# Camera, Bluetooth, GPS, Lights, Power, Charger, USB, RIL
PRODUCT_PACKAGES += \
    camera.msm7x27a \
    libbt-vendor \
    bluetooth.default \
    gps.msm7x27a \
    lights.msm7x27a \
    power.msm7x27a \
    rild \
    charger \
    charger_res_images \
    com.android.future.usb.accessory

# Wi-Fi, Filesystems (F2FS + EXT4), and Built-in Chromium WebView
PRODUCT_PACKAGES += \
    wpa_supplicant \
    libwpa_client \
    hostapd \
    dhcpcd.conf \
    mkfs.f2fs \
    fsck.f2fs \
    e2fsck \
    make_ext4fs \
    webview \
    libwebviewchromium_loader \
    libwebviewchromium_plat_support

# Radio / Baseband / RIL properties
PRODUCT_PROPERTY_OVERRIDES += \
    gsm.version.baseband=V20 \
    ro.telephony.default_network=0 \
    ro.telephony.call_ring.multiple=0 \
    rild.libpath=/system/lib/libril-qc-qmi-1.so \
    rild.libargs=-d/dev/smd0 \
    ril.subscription.types=NV,RUIM \
    persist.radio.apm_sim_not_pwdn=1 \
    ro.telephony.ril_class=JSRQualcommRIL \
    ro.telephony.ril.config=qcomdsds,skippinpukcount,simactivation

# Camera, Media & Qualcomm properties
PRODUCT_PROPERTY_OVERRIDES += \
    camera2.portability.force_api=1 \
    lpa.decode=true \
    com.qc.hardware=true \
    ro.vendor.extension_library=/system/lib/libqc-opt.so \
    media.stagefright.enable-player=true \
    media.stagefright.enable-meta=false \
    media.stagefright.enable-scan=true \
    media.stagefright.enable-http=true \
    media.stagefright.enable-fma2dp=true \
    media.stagefright.enable-aac=true \
    media.stagefright.enable-qcp=true

# Display, Wi-Fi, Low-RAM & Safe Performance properties
PRODUCT_PROPERTY_OVERRIDES += \
    ro.sf.lcd_density=160 \
    ro.opengles.version=131072 \
    wifi.interface=wlan0 \
    persist.graphics.vulkan.disable=true \
    config.disable_atlas=true \
    persist.sys.force_highendgfx=true \
    debug.sf.hw=1 \
    debug.sf.no_hw_vsync=1 \
    debug.composition.type=mdp \
    debug.gr.numframebuffers=3 \
    debug.gralloc.map_fb_memory=1 \
    debug.hwui.partial_updates=false \
    persist.hwc.mdpcomp.enable=false \
    debug.mdpcomp.logs=0 \
    debug.hwc.fakevsync=1 \
    persist.sys.scrollingcache=3 \
    ro.config.max_starting_bg=1 \
    ro.sys.fw.bg_apps_limit=2 \
    ro.hwui.texture_cache_size=16 \
    ro.hwui.layer_cache_size=8 \
    ro.hwui.r_buffer_cache_size=2 \
    ro.hwui.path_cache_size=2 \
    ro.hwui.gradient_cache_size=0.5 \
    ro.hwui.drop_shadow_cache_size=2 \
    ro.hwui.texture_cache_flushrate=0.5 \
    ro.hwui.text_small_cache_width=512 \
    ro.hwui.text_small_cache_height=512 \
    ro.hwui.text_large_cache_width=1024 \
    ro.hwui.text_large_cache_height=512 \
    persist.logd.size=65536 \
    debug.atrace.tags.enableflags=0 \
    profiler.force_disable_err_rpt=1 \
    profiler.force_disable_ulog=1 \
    ro.config.nocheckin=1 \
    ro.kernel.android.checkjni=0 \
    ro.bionic.ld.warning=0 \
    persist.sys.strictmode.disable=1 \
    persist.debug.wfd.enable=0 \
    ro.product.model=LG-E610 \
    ro.product.device=e610 \
    ro.sys.sdcardfs=false \
    persist.sys.usb.config=mtp,adb

PRODUCT_DEFAULT_PROPERTY_OVERRIDES += \
    sys.usb.ffs.aio_compat=1 \
    persist.sys.usb.config=mtp,adb

PRODUCT_NAME := lineage_e610
PRODUCT_DEVICE := e610
PRODUCT_BRAND := LGE
PRODUCT_MODEL := LG-E610
PRODUCT_MANUFACTURER := LGE

TARGET_SCREEN_WIDTH := 320
TARGET_SCREEN_HEIGHT := 480
