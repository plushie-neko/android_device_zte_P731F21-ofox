#
# Copyright (C) 2026 The Android Open Source Project
# SPDX-License-Identifier: Apache-2.0
#

PRODUCT_RELEASE_NAME := P731F21
DEVICE_PATH := device/zte/$(PRODUCT_RELEASE_NAME)

# Inherit base AOSP product config (32-bit ARM)
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)

# Inherit device configuration
$(call inherit-product, $(DEVICE_PATH)/device.mk)

# Inherit OrangeFox-specific settings
$(call inherit-product-if-exists, $(DEVICE_PATH)/fox_P731F21.mk)

# Inherit from TWRP common
$(call inherit-product, vendor/twrp/config/common.mk)

# Device identifiers (must come after all inclusions)
PRODUCT_DEVICE := $(PRODUCT_RELEASE_NAME)
PRODUCT_NAME := twrp_$(PRODUCT_RELEASE_NAME)
PRODUCT_BRAND := ZTE
PRODUCT_MODEL := ZTE Blade L9
PRODUCT_MANUFACTURER := ZTE
PRODUCT_GMS_CLIENTID_BASE := android-zte
