SCRIPTS_ROOT=$(realpath device/samsung/s5e8825-scripts)

if ! grep -q "setCurrentUsbFunctions mass_storage" "hardware/samsung/aidl/usb/gadget/UsbGadget.cpp"; then
  echo "Applying Samsung mass storage patch..."

  (
    cd "hardware/samsung"
    git am -3 "$SCRIPTS_ROOT/patches/hardware_samsung/0001-aidl-usb-gadget-Link-mass_storage.0-when-MTP-or-ADB-.patch"
    git am -3 "$SCRIPTS_ROOT/patches/hardware_samsung/0002-aidl-usb-gadget-Don-t-bail-out-on-mass_storage-link-.patch"
  )
fi
