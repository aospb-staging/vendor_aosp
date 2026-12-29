PRODUCT_VERSION_MAJOR = 24
PRODUCT_VERSION_MINOR = 0

AOSPB_VERSION_MAJOR := 17
AOSPB_VERSION_MINOR := 0
AOSPB_BUILD_VERSION := $(AOSPB_VERSION_MAJOR).$(AOSPB_VERSION_MINOR)
AOSPB_BUILD_DATE := $(shell date -u +%Y%m%d-%H%M)
AOSPB_BUILD_TYPE ?= UNOFFICIAL

ifeq ($(LINEAGE_VERSION_APPEND_TIME_OF_DAY),true)
    LINEAGE_BUILD_DATE := $(shell date -u +%Y%m%d_%H%M%S)
else
    LINEAGE_BUILD_DATE := $(shell date -u +%Y%m%d)
endif

# Set LINEAGE_BUILDTYPE from the env RELEASE_TYPE, for jenkins compat

ifndef LINEAGE_BUILDTYPE
    ifdef RELEASE_TYPE
        # Starting with "LINEAGE_" is optional
        RELEASE_TYPE := $(shell echo $(RELEASE_TYPE) | sed -e 's|^LINEAGE_||g')
        LINEAGE_BUILDTYPE := $(RELEASE_TYPE)
    endif
endif

# Filter out random types, so it'll reset to UNOFFICIAL
ifeq ($(filter RELEASE NIGHTLY SNAPSHOT EXPERIMENTAL,$(LINEAGE_BUILDTYPE)),)
    LINEAGE_BUILDTYPE := UNOFFICIAL
    LINEAGE_EXTRAVERSION :=
endif

ifeq ($(LINEAGE_BUILDTYPE), UNOFFICIAL)
    ifneq ($(TARGET_UNOFFICIAL_BUILD_ID),)
        LINEAGE_EXTRAVERSION := -$(TARGET_UNOFFICIAL_BUILD_ID)
    endif
endif

LINEAGE_VERSION_SUFFIX := $(LINEAGE_BUILD_DATE)-$(LINEAGE_BUILDTYPE)$(LINEAGE_EXTRAVERSION)-$(LINEAGE_BUILD)

# Internal version
LINEAGE_VERSION := $(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR)-$(LINEAGE_VERSION_SUFFIX)

# aosPB version
AOSPB_BUILD := $(LINEAGE_BUILD)
AOSPB_VERSION := $(AOSPB_BUILD_VERSION)-$(AOSPB_BUILD)-$(AOSPB_BUILD_DATE)
AOSPB_DISPLAY_VERSION := aosPB-$(AOSPB_VERSION)

# Display version
LINEAGE_DISPLAY_VERSION := $(AOSPB_DISPLAY_VERSION)

# LineageOS version properties (kept for internal compatibility)
PRODUCT_PRODUCT_PROPERTIES += \
    ro.lineage.version=$(LINEAGE_VERSION) \
    ro.lineage.display.version=$(LINEAGE_DISPLAY_VERSION) \
    ro.lineage.build.version=$(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR) \
    ro.lineage.releasetype=$(LINEAGE_BUILDTYPE)

# aosPB version properties
PRODUCT_PRODUCT_PROPERTIES += \
    ro.aospb.version=$(AOSPB_BUILD_VERSION) \
    ro.aospb.display.version=$(AOSPB_DISPLAY_VERSION) \
    ro.aospb.build.date=$(AOSPB_BUILD_DATE) \
    ro.aospb.releasetype=$(AOSPB_BUILD_TYPE) \
    ro.aospb.device=$(AOSPB_BUILD)
