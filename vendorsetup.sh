SCRIPTS_ROOT=$(realpath device/samsung/s5e8825-scripts)

if ! grep -q "FM_TUNER_BACKDOOR_MIXER" "hardware/samsung_slsi-linaro/exynos/libaudio/audiohal_comv1/proxy/audio_proxy.c"; then
  echo "Applying Samsung FM Tuner audio patches..."
  (
    cd "hardware/samsung_slsi-linaro/exynos"
    git am -3 "$SCRIPTS_ROOT/patches/hardware_samsung/0003-exynos-audiohal_comv1-proxy-Add-a-way-to-disable-FM-.patch"
    git am -3 "$SCRIPTS_ROOT/patches/hardware_samsung/0004-exynos-audiohal_comv1-proxy-Allow-boosting-FM-tuner-.patch"
  )
fi
