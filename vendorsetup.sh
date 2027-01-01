SCRIPTS_ROOT=$(realpath device/samsung/s5e8825-scripts)

if ! grep -q "FM_TUNER_BACKDOOR_MIXER" "hardware/samsung_slsi-linaro/exynos/libaudio/audiohal_comv1/proxy/audio_proxy.c"; then
  echo "Applying Samsung FM Tuner audio patches..."
  (
    cd "hardware/samsung_slsi-linaro/exynos"
    git am -3 "$SCRIPTS_ROOT/patches/hardware_samsung/0003-exynos-audiohal_comv1-proxy-Add-a-way-to-disable-FM-.patch"
    git am -3 "$SCRIPTS_ROOT/patches/hardware_samsung/0004-exynos-audiohal_comv1-proxy-Allow-boosting-FM-tuner-.patch"
  )
fi

if ! grep -q "case DEVICE_CALL_FWD" "hardware/samsung_slsi-linaro/exynos/libaudio/audiohal_comv1/common_audiohal/audio_hw.c"; then
  echo "Applying Samsung call screen audio patch..."
  (
    cd "hardware/samsung_slsi-linaro/exynos"
    git am -3 "$SCRIPTS_ROOT/patches/hardware_samsung/0006-audiohal_comv1-Let-an-app-take-over-the-sound-of-a-c.patch"
  )
fi

if ! grep -q "SLSI_WIFI_HAL_NL_ATTR_CONFIG" "hardware/samsung_slsi/scsc_wifibt/wifi_hal/Android.bp"; then
  echo "Applying Samsung Wi-Fi HAL patch..."
  (
    cd "hardware/samsung_slsi/scsc_wifibt/wifi_hal"
    git am -3 "$SCRIPTS_ROOT/patches/hardware_samsung/0005-wifi_hal-Use-the-netlink-attributes-of-5.3-kernels.patch"
  )
fi

PATCH_DIR="vendor/infinity-x-general-patches"

apply_patch() {
    local target_dir=$1
    local patch_file=$2
    local name=$(basename "$patch_file")

    if [ -d "$target_dir" ]; then
        pushd "$target_dir" >/dev/null
        if git apply --reverse --check "$patch_file" >/dev/null 2>&1; then
            echo "${target_dir}: Already applied ($name)"
        elif git apply "$patch_file" >/dev/null 2>&1; then
            echo "${target_dir}: Successfully applied ($name)"
        else
            echo "========================================================================"
            echo " [!] MERGE CONFLICT / PATCH ERROR"
            echo " Target: ${target_dir}"
            echo " Patch Name: ${name}"
            echo " Patch File: ${patch_file}"
            echo " Details of failure:"
            git apply --check "$patch_file"
            echo "========================================================================"
        fi
        popd >/dev/null
    fi
}

apply_patch "frameworks/base" "../../$PATCH_DIR/frameworks/base/0001-SystemUI-Read-the-colored-status-bar-icons-setting-o.patch"
apply_patch "frameworks/base" "../../$PATCH_DIR/frameworks/base/0002-SystemUI-Pick-the-variable-date-format-once-per-layo.patch"
apply_patch "frameworks/base" "../../$PATCH_DIR/frameworks/base/0003-SystemUI-Apply-the-shade-header-insets-again-once-it.patch"
apply_patch "frameworks/base" "../../$PATCH_DIR/frameworks/base/0004-SystemUI-Pause-the-falsing-proximity-sensor-during-a.patch"
apply_patch "frameworks/base" "../../$PATCH_DIR/frameworks/base/0005-SystemUI-Keep-the-scrims-black-in-the-doze-states.patch"
apply_patch "frameworks/base" "../../$PATCH_DIR/frameworks/base/0006-wm-Clear-the-expanded-shade-state-during-an-unlock-t.patch"
apply_patch "frameworks/base" "../../$PATCH_DIR/frameworks/base/0007-DisplayRefreshRateHelper-Read-Infinity-as-the-highes.patch"
apply_patch "frameworks/base" "../../$PATCH_DIR/frameworks/base/0008-DisplayModeDirector-Watch-the-global-battery-saver-r.patch"
apply_patch "frameworks/base" "../../$PATCH_DIR/frameworks/base/0009-SystemUI-Let-the-always-on-display-draw-in-DOZE_SUSP.patch"
apply_patch "frameworks/base" "../../$PATCH_DIR/frameworks/base/0010-Looper-Look-for-an-interrupt-before-asking-for-the-c.patch"
apply_patch "frameworks/base" "../../$PATCH_DIR/frameworks/base/0011-boot-Compile-the-frame-input-and-binder-paths-ahead-.patch"
apply_patch "frameworks/base" "../../$PATCH_DIR/frameworks/base/0012-wm-Remove-the-back-preview-picture-when-SystemUI-die.patch"
apply_patch "frameworks/base" "../../$PATCH_DIR/frameworks/base/0013-PowerManagerService-Send-the-interaction-boost-on-to.patch"
apply_patch "frameworks/base" "../../$PATCH_DIR/frameworks/base/0014-SystemUI-Open-the-shade-for-swipes-that-begin-just-b.patch"
apply_patch "frameworks/base" "../../$PATCH_DIR/frameworks/base/0015-SystemUI-Remove-the-blur-together-with-the-dim-when-.patch"
apply_patch "frameworks/base" "$SCRIPTS_ROOT/patches/frameworks_base/0001-SystemUI-Only-dim-the-panel-while-a-finger-is-on-the.patch"
apply_patch "frameworks/base" "$SCRIPTS_ROOT/patches/frameworks_base/0002-SystemUI-Don-t-replay-an-old-fingerprint-touch-from-.patch"
apply_patch "frameworks/opt/telephony" "$SCRIPTS_ROOT/patches/frameworks_opt_telephony/0001-RIL-Don-t-listen-to-the-other-SIM-during-an-IMS-call.patch"
apply_patch "frameworks/opt/telephony" "$SCRIPTS_ROOT/patches/frameworks_opt_telephony/0002-RIL-Tell-the-modem-when-there-is-no-VoLTE.patch"
apply_patch "frameworks/opt/telephony" "$SCRIPTS_ROOT/patches/frameworks_opt_telephony/0003-ServiceStateTracker-Report-NR-as-the-voice-network-i.patch"
apply_patch "hardware/samsung" "$SCRIPTS_ROOT/patches/hardware_samsung/0007-aidl-fingerprint-Wait-longer-for-the-finger-light.patch"
apply_patch "hardware/samsung" "$SCRIPTS_ROOT/patches/hardware_samsung/0008-sensors-Start-the-thread-of-a-sensor-once-it-is-cons.patch"
apply_patch "packages/apps/DeviceDiagnostics" "../../../$PATCH_DIR/packages/apps/DeviceDiagnostics/0001-DeviceDiagnostics-Don-t-call-the-storage-lifetime-ba.patch"
apply_patch "packages/apps/Dialer" "../../../$PATCH_DIR/packages/apps/Dialer/0001-InCallUI-Don-t-read-credential-encrypted-preferences.patch"
apply_patch "packages/apps/Launcher3" "../../../$PATCH_DIR/packages/apps/Launcher3/0001-quickstep-Let-Clear-all-work-for-recent-tasks-withou.patch"
apply_patch "packages/apps/Launcher3" "../../../$PATCH_DIR/packages/apps/Launcher3/0002-Launcher3-Read-custom-seek-bar-attributes-from-the-L.patch"
apply_patch "packages/apps/Launcher3" "../../../$PATCH_DIR/packages/apps/Launcher3/0003-quickstep-Keep-the-navbar-burn-in-interval-at-least-.patch"
apply_patch "packages/apps/Launcher3" "../../../$PATCH_DIR/packages/apps/Launcher3/0004-Launcher3-Don-t-restart-when-the-Google-app-toggles-.patch"
apply_patch "packages/apps/Launcher3" "../../../$PATCH_DIR/packages/apps/Launcher3/0005-quickstep-Don-t-fade-the-gesture-handle-while-the-sh.patch"
apply_patch "packages/apps/Launcher3" "../../../$PATCH_DIR/packages/apps/Launcher3/0006-quickstep-Use-a-new-transaction-for-each-frame-of-th.patch"
apply_patch "packages/modules/Bluetooth" "../../../$PATCH_DIR/packages/modules/Bluetooth/0001-Bluetooth-Don-t-drop-connectAudio-while-a-disconnect.patch"
apply_patch "packages/services/Telecomm" "../../../$PATCH_DIR/packages/services/Telecomm/0001-Telecom-Don-t-disconnect-SCO-when-the-Bluetooth-rout.patch"
