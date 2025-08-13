include $(TOPDIR)/rules.mk

PKG_NAME:=lua-bit-numberlua
PKG_RELEASE:=1
PKG_VERSION:=1.0.0

PKG_SOURCE_PROTO:=git
PKG_SOURCE_URL:=https://github.com/davidm/lua-bit-numberlua.git
PKG_SOURCE_VERSION:=30b6828b298b46411b548202d40524caba06a99c

include $(INCLUDE_DIR)/package.mk

define Package/lua-bit-numberlua
	CATEGORY:=Libraries
	TITLE:=Backport features of bit32 to Lua 5.1
endef

define Package/lua-bit-numberlua/description
	This is a library that backports features of bit32 to Lua 5.1
endef

define Build/Compile
endef

define Package/lua-bit-numberlua/install
	$(INSTALL_DIR) $(1)/usr/share/lua/bit
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/lmod/bit/numberlua.lua $(1)/usr/share/lua/bit
endef

$(eval $(call BuildPackage,lua-bit-numberlua))