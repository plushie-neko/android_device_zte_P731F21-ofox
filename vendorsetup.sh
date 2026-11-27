#!/usr/bin/env bash
#
# OrangeFox build environment variables for ZTE Blade L9 (P731F21)
#

FDEVICE="P731F21"

fox_get_target_device() {
    local chkdev
    chkdev=$(echo "${BASH_SOURCE[0]:-}" | grep -w "$FDEVICE" || true)
    if [ -n "$chkdev" ]; then
        FOX_BUILD_DEVICE="$FDEVICE"
    else
        chkdev=$(set | grep BASH_ARGV | grep -w "$FDEVICE" || true)
        if [ -n "$chkdev" ]; then
            FOX_BUILD_DEVICE="$FDEVICE"
        fi
    fi
}

if [ -z "$1" ] && [ -z "$FOX_BUILD_DEVICE" ]; then
    fox_get_target_device
fi

if [ "$1" = "$FDEVICE" ] || [ "$FOX_BUILD_DEVICE" = "$FDEVICE" ]; then
    export ALLOW_MISSING_DEPENDENCIES=true
    export TARGET_DEVICE_ALT="P731F21,P731F21_1"
    export FOX_TARGET_DEVICES="P731F21,P731F21_1"

    # A/B recovery-in-boot + dynamic partitions
    export FOX_AB_DEVICE=1
    export FOX_RECOVERY_BOOT_PARTITION="/dev/block/by-name/boot"
    export FOX_RECOVERY_SYSTEM_PARTITION="/dev/block/mapper/system"
    export FOX_RECOVERY_VENDOR_PARTITION="/dev/block/mapper/vendor"

    # Shell & utilities (kept lean for 35 MiB boot partition)
    export FOX_USE_BASH_SHELL=1
    export FOX_ASH_IS_BASH=1
    export FOX_USE_TAR_BINARY=1
    export FOX_USE_LZ4_BINARY=1
    export FOX_USE_ZSTD_BINARY=1
    export FOX_USE_XZ_UTILS=1
    export FOX_USE_BUSYBOX_BINARY=1
    export FOX_USE_DATE_BINARY=1
    export FOX_DELETE_AROMAFM=1
    export FOX_VANILLA_BUILD=1

    # Storage paths
    export FOX_SETTINGS_ROOT_DIRECTORY=/data/recovery
    export FOX_MISCELLANEOUS_ROOT_DIRECTORY=/sdcard

    # Maintainer / build tag
    export OF_MAINTAINER="${OF_MAINTAINER:-plushie-neko}"
    export FOX_BUILD_TYPE="${FOX_BUILD_TYPE:-Unofficial}"
fi
