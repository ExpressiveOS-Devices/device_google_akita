#
# SPDX-FileCopyrightText: 2020 The Android Open-Source Project
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-FileCopyrightText: The Calyx Institute
# SPDX-License-Identifier: Apache-2.0
#

TARGET_BOARD_INFO_FILE := $(DEVICE_PATH)/board-info.txt
TARGET_BOOTLOADER_BOARD_NAME := $(DEVICE_CODENAME)
TARGET_SCREEN_DENSITY := 420

# Security - must be defined before including BoardConfig-common.mk
BOOT_SECURITY_PATCH := 2026-12-05
VENDOR_SECURITY_PATCH := $(BOOT_SECURITY_PATCH)

KERNEL_IMAGES_PATH ?= vendor/google/$(TARGET_BOOTLOADER_BOARD_NAME)-kernel-images

include device/google/zuma/BoardConfig-common.mk

# SEPolicy
BOARD_VENDOR_SEPOLICY_DIRS += \
    $(DEVICE_PATH)/sepolicy/vendor \
    hardware/google/pixel-sepolicy/vibrator/common \
    hardware/google/pixel-sepolicy/vibrator/cs40l26

SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += \
    $(DEVICE_PATH)/sepolicy/system_ext/private

SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS += \
    $(DEVICE_PATH)/sepolicy/system_ext/public

# WiFi
include $(DEVICE_PATH)/wifi/BoardConfig-wifi.mk

include $(VENDOR_PATH)/BoardConfigVendor.mk

# Keep app odex on /system rather than system_other so OTA installs keep AOT code.
BOARD_USES_SYSTEM_OTHER_ODEX :=

# Wild Kernels (ExpressiveOS: root out of the box): eos-make.sh sets EOS_WILD_BOOT.
ifneq ($(EOS_WILD_BOOT),)
BOARD_PREBUILT_BOOTIMAGE := $(EOS_WILD_BOOT)
endif
