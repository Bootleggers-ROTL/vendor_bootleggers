# Ignore overlays on RRO builds
PRODUCT_ENFORCE_RRO_EXCLUDED_OVERLAYS += \
    vendor/bootleggers/overlay \
    vendor/shishufied/overlays

# Cloned app exemption
PRODUCT_COPY_FILES += \
    vendor/bootleggers/prebuilt/common/etc/sysconfig/preinstalled-packages-platform-bootleggers-product.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/sysconfig/preinstalled-packages-platform-bootleggers-product.xml

# Call our special makefiles before anything
include vendor/bootleggers/config/btlg_packages.mk
include vendor/bootleggers/config/btlg_version.mk

# Call the shishufied vendor to build all the personalization part
include vendor/shishufied/config.mk

# Call special ringtones makefile
include vendor/bootleggers/config/btlg_audio.mk