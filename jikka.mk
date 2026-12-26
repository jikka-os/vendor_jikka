# JikkaOS customization layer (built on Resurrected Remix 17.0 / LineageOS 24.0)

# Lean bundled GApps (Play Store + Play Services + SetupWizard) sized for samurai's 4.18 GiB system partition
$(call inherit-product, vendor/gms/gms_pico.mk)
$(call inherit-product, vendor/rr/config/gms_setup.mk)

# Unpacked PrebuiltGmsCoreVic from com.google.android.gmssystem.prodvic.apex (Linux 4.14 lacks EROFS)
PRODUCT_PACKAGES += \
    JikkaGmsCore

PRODUCT_COPY_FILES += \
    vendor/jikka/gms/etc/permissions/privapp_allowlist_com.google.android.gmssystem.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/privapp_allowlist_com.google.android.gmssystem.xml \
    vendor/jikka/gms/etc/sysconfig/preinstalled_packages_com.google.android.gmssystem.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/sysconfig/preinstalled_packages_com.google.android.gmssystem.xml

# JikkaOS custom red-on-black AMOLED boot animation
TARGET_BOOTANIMATION := vendor/jikka/bootanimation/bootanimation.zip

# JikkaOS overlays (Dark Mode default + PikaOS Parrot default wallpaper)
PRODUCT_PACKAGE_OVERLAYS += vendor/jikka/overlay

# Pre-installed apps & PikaOS wallpapers
PRODUCT_PACKAGES += \
    JikkaWallpapers \
    MKM \
    ApexCore \
    DeviceInsight \
    BSGGCam

PRODUCT_PRODUCT_PROPERTIES += \
    ro.jikka.version=1.0
