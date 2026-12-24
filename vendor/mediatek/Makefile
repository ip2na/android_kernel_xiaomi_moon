export TOP := $(abspath $(srctree))
export CFG_FM_PLAT := mt6631
export CFG_FM_CHIP := mt6631
export CFG_BUILD_CONNAC2 := false

obj-$(CONFIG_MTK_VENDOR_UDC) += kernel_modules/udc/
obj-$(CONFIG_MTK_VENDOR_FPSGO) += kernel_modules/fpsgo_cus/
obj-$(CONFIG_MTK_VENDOR_WMT) += kernel_modules/connectivity/common/
obj-$(CONFIG_MTK_VENDOR_FMRADIO) += kernel_modules/connectivity/fmradio/
export AUTOCONF_H := $(abspath $(objtree)/include/generated/autoconf.h)
obj-$(CONFIG_MTK_VENDOR_GPS) += kernel_modules/connectivity/gps/gps_stp/
export BT_PLATFORM := connac1x
obj-$(CONFIG_MTK_VENDOR_WIFI_ADAPTOR) += kernel_modules/connectivity/wlan/adaptor/
obj-$(CONFIG_MTK_VENDOR_BT) += kernel_modules/connectivity/bt/mt66xx/wmt/
