# LineageOS 14.1 (Android 7.1.2) Port for LG Optimus L5 (E610 / m4)

Device trees, kernel/framework/HAL patches, and flashable TWRP speed & touch fix zip for **LG Optimus L5 (`e610`, MSM7225A, Adreno 200, 512 MB RAM)** on **LineageOS 14.1 (`cm-14.1`)**.

## Key Features & Fixes
- **MDP3 Hardware 2D Blit (`HWC_BLIT`)**: Fixed dropped `-DUSE_MDP3` flag in `hardware/qcom/display-caf/msm7x27a`, enabled Copybit in `hwc.cpp`, added safe NULL guards for synchronous MDP3 copybit.
- **Smooth Scrolling & Lockscreen Unlock**:
  - Patched `drivers/input/touchscreen/melfas_ts.c` to run touch I2C reads directly in the real-time `SCHED_FIFO` threaded IRQ (`irq/295-mcs8000`) instead of a `nice 0` `kworker` (fixes 43–89 ms gaps that cleared Android's `VelocityTracker`).
  - Added `touch_mcs8000.idc` and disabled `FalsingManager` (`config_HICEnabledDefault = false`).
- **Graphics & UI Responsiveness**:
  - Enabled triple buffering (`NUM_FRAMEBUFFER_SURFACE_BUFFERS := 3`) and HWUI `SwapBehavior::Discard` (`debug.hwui.partial_updates=false`).
  - Enabled SystemUI GPU acceleration (`persist.sys.force_highendgfx=true`) with `ro.config.low_ram=true`.
  - Disabled LiveDisplay night color matrix by default (`config_defaultLiveDisplayMode = 0`) so SurfaceFlinger doesn't fall back from `HWC_BLIT`.
  - Wired PowerHAL (`power.msm7x27a.so`) to trigger `interactive` governor `boostpulse` on touch/launch/wake.
- **Storage & Memory**:
  - Backported **F2FS** and **LZ4 zRAM** into `kernel/lge/msm7x27a-common` (`3.4.0-CM`).
  - Custom **TWRP 3.x** build support with F2FS and proper `e610` device assertions.
  - Developer Options CPU overclock control (`800` / `1000` / `1100 MHz`).
- **Bluetooth 3.0 & Wi-Fi**: Fixed BT 3.0 legacy HCI initialization (`system/bt` + `BluetoothManagerService`) and `librasdioif.ko` loading.

## Contents
- `device/lge/e610/` & `device/lge/msm7x27a-common/` — Full LineageOS 14.1 device trees (full publishable ROM with WebView, RIL/SIM, OOBE, Wi-Fi, BT, Camera, GPS, Audio, Sensors).
- `patches/` — Clean `git diff` patches for:
  - `kernel-lge-msm7x27a-common.patch` (base: `TeamVee/lge-kernel-lproj`)
  - `hardware-qcom-display-caf-msm7x27a.patch` (base: `TeamVee/android_hardware_qcom_display-caf_msm7x27a`)
  - `build.patch`, `external-toybox.patch`, `frameworks-base.patch`, `frameworks-native.patch`, `hardware-ril.patch`, `packages-apps-Settings.patch`, `system-bt.patch` (base: LineageOS `cm-14.1`)
- `los14-e610-speed-fix-twrp.zip` — Flashable TWRP zip applying all graphics, PowerHAL, RAM/LMK/zRAM, and kernel touchscreen RT IRQ fixes onto an existing LOS 14.1 install (no wipe needed).

## Applying Patches
```bash
# Inside your LineageOS 14.1 (cm-14.1) source tree:
cp -r device/lge/* <los14>/device/lge/

for p in build external/toybox frameworks/base frameworks/native hardware/ril packages/apps/Settings system/bt hardware/qcom/display-caf/msm7x27a kernel/lge/msm7x27a-common; do
  patch_file="patches/$(echo "$p" | tr '/' '-').patch"
  git -C "<los14>/$p" apply "$PWD/$patch_file"
done
```

## Building
```bash
source build/envsetup.sh
lunch lineage_e610-userdebug
mka recoveryimage   # Custom TWRP 3.x with F2FS
mka bacon           # Full LineageOS 14.1 flashable zip
```
