PRODUCT_VERSION_MAJOR = 21
PRODUCT_VERSION_MINOR = 0

# NervOS version variables. Lineage's own LINEAGE_* names are kept at the end of this
# file as aliases, so everything that still reads them (build.prop, OTA, Updater,
# device trees) keeps working. Env names LINEAGE_BUILDTYPE, RELEASE_TYPE,
# LINEAGE_VERSION_APPEND_TIME_OF_DAY and TARGET_UNOFFICIAL_BUILD_ID are still honoured.

# Device codename (exported by breakfast / lunch wrappers, may be empty)
NERV_BUILD := $(or $(NERV_BUILD),$(LINEAGE_BUILD))

ifneq ($(filter true,$(NERVOS_VERSION_APPEND_TIME_OF_DAY) $(LINEAGE_VERSION_APPEND_TIME_OF_DAY)),)
    NERVOS_BUILD_DATE := $(shell date -u +%Y%m%d_%H%M%S)
else
    NERVOS_BUILD_DATE := $(shell date -u +%Y%m%d)
endif

# Build type from the env RELEASE_TYPE (jenkins compat), NERVOS_BUILDTYPE or LINEAGE_BUILDTYPE
NERVOS_BUILDTYPE := $(or $(NERVOS_BUILDTYPE),$(LINEAGE_BUILDTYPE))
ifndef NERVOS_BUILDTYPE
    ifdef RELEASE_TYPE
        # Starting with "NERVOS_" or "LINEAGE_" is optional
        RELEASE_TYPE := $(shell echo $(RELEASE_TYPE) | sed -e 's|^NERVOS_||g' -e 's|^LINEAGE_||g')
        NERVOS_BUILDTYPE := $(RELEASE_TYPE)
    endif
endif

# Filter out random types, so it'll reset to UNOFFICIAL
ifeq ($(filter RELEASE NIGHTLY SNAPSHOT EXPERIMENTAL,$(NERVOS_BUILDTYPE)),)
    NERVOS_BUILDTYPE := UNOFFICIAL
    NERVOS_EXTRAVERSION :=
endif

ifeq ($(NERVOS_BUILDTYPE), UNOFFICIAL)
    ifneq ($(TARGET_UNOFFICIAL_BUILD_ID),)
        NERVOS_EXTRAVERSION := -$(TARGET_UNOFFICIAL_BUILD_ID)
    endif
endif

NERVOS_VERSION_SUFFIX := $(NERVOS_BUILD_DATE)-$(NERVOS_BUILDTYPE)$(NERVOS_EXTRAVERSION)-$(NERV_BUILD)

# Internal version
NERVOS_VERSION := $(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR)-$(NERVOS_VERSION_SUFFIX)

# Display version
NERVOS_DISPLAY_VERSION := $(PRODUCT_VERSION_MAJOR)-$(NERVOS_VERSION_SUFFIX)

# Pass nerv values into legacy LINEAGE_* variables
LINEAGE_BUILD := $(NERV_BUILD)
LINEAGE_BUILD_DATE := $(NERVOS_BUILD_DATE)
LINEAGE_BUILDTYPE := $(NERVOS_BUILDTYPE)
LINEAGE_EXTRAVERSION := $(NERVOS_EXTRAVERSION)
LINEAGE_VERSION_SUFFIX := $(NERVOS_VERSION_SUFFIX)
LINEAGE_VERSION := $(NERVOS_VERSION)
LINEAGE_DISPLAY_VERSION := $(NERVOS_DISPLAY_VERSION)

# Expose NervOS properties while keeping legacy LineageOS ones populated
PRODUCT_SYSTEM_PROPERTIES += \
    ro.nervos.version=$(NERVOS_VERSION) \
    ro.nervos.display.version=$(NERVOS_DISPLAY_VERSION) \
    ro.nervos.releasetype=$(NERVOS_BUILDTYPE) \
    ro.lineage.version=$(LINEAGE_VERSION) \
    ro.lineage.display.version=$(LINEAGE_DISPLAY_VERSION) \
    ro.lineage.releasetype=$(LINEAGE_BUILDTYPE) \
    ro.modversion=$(NERVOS_VERSION)
