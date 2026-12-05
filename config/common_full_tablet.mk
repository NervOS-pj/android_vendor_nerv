# Inherit mobile full common Lineage stuff
$(call inherit-product, vendor/nerv/config/common_mobile_full.mk)

# Inherit tablet common Lineage stuff
$(call inherit-product, vendor/nerv/config/tablet.mk)

$(call inherit-product, vendor/nerv/config/telephony.mk)
