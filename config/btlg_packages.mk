# Our Bootleg apps bundle
## Core apps
PRODUCT_PACKAGES += \
    Jelly \
    LatinIME \
    ShishufiedWalls \
    ThemePicker

## Setting this as true to build our main apps, can be disabled
BOOTLEGGERS_BUILD_APPS_BUNDLE ?= true
## Whether we want to use Aperture instead of Camera2, can be disabled
BOOTLEGGERS_DEVICE_SUPPORTS_APERTURE ?= true

## Whether the device supports Aperture or want to use the regular camera2
ifeq ($(BOOTLEGGERS_DEVICE_SUPPORTS_APERTURE),true)
    PRODUCT_PACKAGES += \
        Aperture
else
    PRODUCT_PACKAGES += \
        Camera2
endif

## Adding our app bundle for AOSP and GApps
ifeq ($(BOOTLEGGERS_BUILD_APPS_BUNDLE),true)
    PRODUCT_PACKAGES += \
	    Canvas \
        Etar \
        ExactCalculator \
    	Glimpse
endif

# Face Unlock
ifneq ($(TARGET_FACE_UNLOCK_SUPPORTED),false)
PRODUCT_PACKAGES += \
    FaceUnlock

PRODUCT_SYSTEM_EXT_PROPERTIES += \
    ro.face.sense_service=true

PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.biometrics.face.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/android.hardware.biometrics.face.xml

PRODUCT_ARTIFACT_PATH_REQUIREMENT_ALLOWED_LIST += \
    system/etc/default-permissions/default_permissions_co.aospa.sense.xml \
    system/etc/permissions/privapp_whitelist_co.aospa.sense.xml \
    system/etc/permissions/android.hardware.biometrics.face.xml \
    system/etc/sysconfig/hiddenapi-whitelist-co.aospa.sense.xml \
    system/lib64/libFaceDetectCA.so \
    system/lib64/libMegviiUnlock-jni-1.2.so \
    system/lib64/libMegviiUnlock.so \
    system/lib64/libmegface.so \
    system/lib64/libzstd.so \
    system/priv-app/FaceUnlock/FaceUnlock.apk
endif
