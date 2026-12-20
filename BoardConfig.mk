#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

include device/sharp/sdm845-common/BoardConfigCommon.mk

DEVICE_PATH := device/sharp/pucci

# Assert
TARGET_OTA_ASSERT_DEVICE := pucci

# Display
TARGET_SCREEN_DENSITY := 480

# Kernel
TARGET_KERNEL_CONFIG += vendor/sharp/pucci.config

# Properties
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# Inherit from the proprietary version
include vendor/sharp/pucci/BoardConfigVendor.mk
