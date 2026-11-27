LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),P731F21)
include $(call all-subdir-makefiles,$(LOCAL_PATH))
endif
