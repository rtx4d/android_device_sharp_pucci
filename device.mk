#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Get non-open-source specific aspects
$(call inherit-product, vendor/sharp/pucci/pucci-vendor.mk)

# Boot animation
TARGET_SCREEN_HEIGHT := 2280
TARGET_SCREEN_WIDTH := 1080

# Overlays
DEVICE_PACKAGE_OVERLAYS += \
    $(LOCAL_PATH)/overlay \
    $(LOCAL_PATH)/overlay-lineage

PRODUCT_PACKAGES += \
    WifiOverlayPucci

# Screen density
PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := xxhdpi

# Inherit from sdm845-common
$(call inherit-product, device/sharp/sdm845-common/sdm845.mk)

# Camera
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/camera/camxoverridesettings.txt:$(TARGET_COPY_OUT_VENDOR)/etc/camera/camxoverridesettings.txt

PRODUCT_PACKAGES += \
    libcomparetf2_shim \
    libdemangle.vendor \
    vendor.qti.hardware.camera.device@1.0.vendor

# Input
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/idc/shtps_rmi.idc:$(TARGET_COPY_OUT_VENDOR)/usr/idc/shtps_rmi.idc \
    $(LOCAL_PATH)/keylayout/gpio-keys2.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/gpio-keys2.kl \
    $(LOCAL_PATH)/keylayout/qpnp_pon2.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/qpnp_pon2.kl \
    $(LOCAL_PATH)/keylayout/uinput-fpc.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/uinput-fpc.kl

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# VeilView
PRODUCT_PACKAGES += \
    VeilView
