#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

PRODUCT_MAKEFILES := \
    $(LOCAL_DIR)/twrp_ussi_arm64.mk

COMMON_LUNCH_CHOICES := \
    twrp_ussi_arm64-eng \
    twrp_ussi_arm64-userdebug

# TARGET_RELEASE only exists on Android 13+ manifests, and ap2a is the
# Android 14 release name. Listing it on 11/12.1 breaks lunch with
# "Invalid variant: ap2a", so only offer it on newer trees.
ifneq ($(TARGET_RELEASE),)
COMMON_LUNCH_CHOICES += \
    twrp_ussi_arm64-ap2a-eng \
    twrp_ussi_arm64-ap2a-userdebug
endif
