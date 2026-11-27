#
# Copyright (C) 2026 The Android Open Source Project
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := device/zte/P731F21

# Shipping API level (Android 11)
PRODUCT_SHIPPING_API_LEVEL := 30

# Dynamic partitions & A/B
PRODUCT_USE_DYNAMIC_PARTITIONS := true
AB_OTA_UPDATER := true
AB_OTA_PARTITIONS += \
    boot \
    dtbo \
    odmko \
    product \
    socko \
    system \
    system_ext \
    vbmeta \
    vbmeta_product \
    vbmeta_system \
    vbmeta_system_ext \
    vbmeta_vendor \
    vendor

# A/B Boot Control & Update Engine
PRODUCT_PACKAGES += \
    android.hardware.boot@1.1-impl \
    android.hardware.boot@1.1-impl.recovery \
    android.hardware.boot@1.1-service \
    update_engine \
    update_engine_sideload \
    update_verifier

# Fastbootd
PRODUCT_PACKAGES += \
    fastbootd \
    android.hardware.fastboot@1.0-impl-mock \
    android.hardware.fastboot@1.0-impl-mock.recovery

# Filesystem & storage tools
PRODUCT_PACKAGES += \
    e2fsck \
    mke2fs \
    resize2fs \
    tune2fs \
    fsck.f2fs \
    mkfs.f2fs

# Keep ramdisk lean to fit comfortably inside the 35 MiB boot_a/boot_b partition
TW_EXCLUDE_APEX := true
TW_EXCLUDE_TWRPAPP := true

# Device assertions
TARGET_OTA_ASSERT_DEVICE := P731F21,P731F21_1

# Display
TW_FRAMERATE := 60
TARGET_RECOVERY_PIXEL_FORMAT := RGBX_8888
TARGET_USES_MKE2FS := true

# Adiantum FBE v2 + metadata encryption props (matches stock vendor/build.prop & fstab)
PRODUCT_PROPERTY_OVERRIDES += \
    ro.crypto.dm_default_key.options_format.version=2 \
    ro.crypto.volume.filenames_mode=adiantum \
    ro.crypto.volume.metadata.method=dm-default-key \
    ro.crypto.volume.options=adiantum:adiantum:v2

# Recovery security patch override for decryption compatibility
PLATFORM_VERSION := 16.1.0
PLATFORM_VERSION_LAST_STABLE := $(PLATFORM_VERSION)
PLATFORM_SECURITY_PATCH := 2099-12-31
VENDOR_SECURITY_PATCH := $(PLATFORM_SECURITY_PATCH)
