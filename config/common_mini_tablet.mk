# Inherit mobile mini common Lineage stuff
$(call inherit-product, vendor/nerv/config/common_mobile_mini.mk)

# Inherit tablet common Lineage stuff
$(call inherit-product, vendor/nerv/config/tablet.mk)

$(call inherit-product, vendor/nerv/config/telephony.mk)
