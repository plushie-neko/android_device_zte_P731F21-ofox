# OrangeFox Recovery Device Tree — ZTE Blade L9 (`P731F21`)

Hardware-verified OrangeFox (`fox_12.1`) device tree for the **ZTE Blade L9** (Unisoc SC7731E / `sp7731e_1h10`).

## Device Specifications

| Property | Value |
|---|---|
| Model | ZTE Blade L9 (`P731F21` / `P731F21_1`) |
| SoC | Unisoc SC7731E (Quad-core ARM Cortex-A7, `armv7-a-neon`, 32-bit) |
| RAM / Storage | 1 GB RAM / 32 GB eMMC |
| Display | 480 × 960 (18:9, 240 dpi, `sprd_backlight`) |
| Touchscreen | Built-in (`tlsc6x_v3`, `betterlife_ts`) |
| Partition Layout | A/B (`recovery-as-boot`), Dynamic Partitions (`super` = 2475 MiB, `group_unisoc` = 2471 MiB) |
| Boot Header | Android Boot Image v2 (`pagesize=2048`, uncompressed `Image`, embedded DT table `dtb.img`, GZIP ramdisk) |
| Encryption | F2FS `/data` with Adiantum FBE v2 + Metadata Encryption |
| USB Controller | `musb-hdrc.0.auto` (ConfigFS) |

## Building on GitHub Actions

1. Push this directory as a GitHub repository.
2. Open **Actions → Build OrangeFox Recovery (ZTE Blade L9 - P731F21) → Run workflow**.
3. Download the `OrangeFox-ZTE-Blade-L9-P731F21` artifact containing `OrangeFox-P731F21-boot.img` (and `OrangeFox-*.zip`).

> Note: `prebuilt/Image` (16.5 MiB) and `prebuilt/dtb.img` (86 KiB) are extracted from stock `GEN_AE_L9_V1.0` (`4.14.193+`). When pushing to GitHub, regular git handles these sizes directly (well under GitHub's 100 MiB file limit).

## Flashing

Because Blade L9 uses **recovery-as-boot** (`BOARD_USES_RECOVERY_AS_BOOT := true`), flashing `OrangeFox-P731F21-boot.img` to `boot_a` replaces the boot image (remember to keep a backup of stock `boot_a`!):

- **Via Fastboot (if supported on your bootloader):**
  ```bash
  fastboot flash boot_a OrangeFox-P731F21-boot.img
  fastboot reboot recovery
  ```
- **Via `spd_dump` (Spreadtrum Download Mode):**
  ```bash
  spd_dump --wait 180 fdl fdl1-sign.bin 0x50002e00 fdl fdl2-sign.bin 0x9efffe00 exec \
    skip_confirm 1 w boot_a OrangeFox-P731F21-boot.img reboot-recovery
  ```
- Once booted into OrangeFox, you can flash the generated `OrangeFox-*.zip` (or restore stock `boot_a` + reflash OrangeFox ramdisk via OrangeFox's built-in "Flash Current OrangeFox" / MagiskBoot repacker so Android still boots cleanly!).
