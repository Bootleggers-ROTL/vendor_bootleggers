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