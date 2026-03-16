PREBUILT_PATH := device/xiaomi/sheng-prebuilt

AB_OTA_PARTITIONS += \
    vendor_boot \
    vendor_dlkm

# Kernel (prebuilt)
#BOARD_PREBUILT_DTBIMAGE_DIR := $(KERNEL_PATH)/images/dtb.img
BOARD_PREBUILT_DTBOIMAGE := $(PREBUILT_PATH)/images/dtbo.img
TARGET_PREBUILT_KERNEL := $(PREBUILT_PATH)/images/kernel
TARGET_PREBUILT_DTB := $(PREBUILT_PATH)/images/dtb.img
BOARD_MKBOOTIMG_ARGS += --dtb $(TARGET_PREBUILT_DTB)

# Kernel modules (prebuilt)
RAMDISK_MODULES_PATH := $(PREBUILT_PATH)/modules/ramdisk
BOARD_VENDOR_RAMDISK_KERNEL_MODULES := $(wildcard $(RAMDISK_MODULES_PATH)/*.ko)
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(patsubst %,$(RAMDISK_MODULES_PATH)/%,$(shell cat $(RAMDISK_MODULES_PATH)/modules.load))
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD  := $(patsubst %,$(RAMDISK_MODULES_PATH)/%,$(shell cat $(RAMDISK_MODULES_PATH)/modules.load.recovery))
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_BLOCKLIST_FILE := $(RAMDISK_MODULES_PATH)/modules.blocklist

# Partitions (prebuilt)
BOARD_PREBUILT_VENDOR_DLKMIMAGE := $(PREBUILT_PATH)/images/vendor_dlkm.img
BOARD_PREBUILT_SYSTEM_DLKMIMAGE := $(PREBUILT_PATH)/images/system_dlkm.img

TARGET_COPY_OUT_VENDOR_DLKM := vendor_dlkm
TARGET_COPY_OUT_SYSTEM_DLKM := system_dlkm

# Kernel (prebuilt)
PRODUCT_COPY_FILES += \
    $(PREBUILT_PATH)/images/dtb.img:dtb.img
