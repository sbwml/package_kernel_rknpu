include $(TOPDIR)/rules.mk
include $(INCLUDE_DIR)/kernel.mk

PKG_NAME:=rknpu
PKG_VERSION:=0.9.8
PKG_RELEASE:=1

include $(INCLUDE_DIR)/package.mk

define KernelPackage/rknpu
  SUBMENU:=Other modules
  TITLE:=Rockchip RKNPU driver
  DEPENDS:=@TARGET_rockchip +kmod-drm-rockchip
  KCONFIG:=CONFIG_SYNC_FILE=y
  FILES:=$(PKG_BUILD_DIR)/rknpu.ko
  AUTOLOAD:=$(call AutoProbe,rknpu)
endef

define Package/rknpu/description
  This package provides support for Rockchip NPU acceleration.
endef

define Build/Compile
	+$(KERNEL_MAKE) $(PKG_JOBS) \
		M=$(PKG_BUILD_DIR) \
		modules
endef

$(eval $(call KernelPackage,rknpu))
