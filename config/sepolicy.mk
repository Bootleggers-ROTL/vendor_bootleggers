# Include LineageOS SEPolicy 
ifneq ($(wildcard device/lineage/sepolicy/common/sepolicy.mk),)
  $(eval include device/lineage/sepolicy/common/sepolicy.mk)
endif

# Include BTLG SEPolicy
ifneq ($(wildcard device/bootleg/sepolicy/sepolicy.mk),)
  $(eval include device/bootleg/sepolicy/sepolicy.mk)
endif