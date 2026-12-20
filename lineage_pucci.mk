#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

$(call inherit-product, device/sharp/pucci/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Device identifier. This must come after all inclusions.
PRODUCT_NAME := lineage_pucci
PRODUCT_DEVICE := pucci
PRODUCT_BRAND := SHARP
PRODUCT_MODEL := AQUOS R2 compact
PRODUCT_MANUFACTURER := SHARP

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="SG803SH-user 11 S2003 03.00.00 release-keys" \
    BuildFingerprint=SHARP/Aquos_QE72/Aquos:11/S2003/03.00.00:user/release-keys

PRODUCT_GMS_CLIENTID_BASE := android-sharp
