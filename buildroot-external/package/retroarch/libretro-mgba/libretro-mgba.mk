################################################################################
#
# MGBA
#
################################################################################
LIBRETRO_MGBA_VERSION = 0.10.2
LIBRETRO_MGBA_SITE = $(call github,mgba-emu,mgba,$(LIBRETRO_MGBA_VERSION))

# Configs for libretro
LIBRETRO_MGBA_CONF_OPTS += -DBUILD_LIBRETRO=ON
LIBRETRO_MGBA_CONF_OPTS += -DBUILD_QT=OFF
LIBRETRO_MGBA_CONF_OPTS += -DBUILD_SDL=OFF
# CMake 4.x removed compatibility with cmake_minimum_required < 3.5;
# mgba 0.10.2 still declares an older minimum. Allow configuring anyway.
LIBRETRO_MGBA_CONF_OPTS += -DCMAKE_POLICY_VERSION_MINIMUM=3.5

# Reusing raspi configs for ARM
ifeq ($(BR2_arm),y)
	LIBRETRO_MGBA_CONF_OPTS += -DBUILD_RASPI=ON
endif

ifeq ($(BR2_PACKAGE_HAS_LIBEGL),y)
	LIBRETRO_MGBA_CONF_OPTS += -DBUILD_GLES2=ON
endif

define LIBRETRO_MGBA_INSTALL_TARGET_CMDS
	$(INSTALL) -D $(@D)/mgba_libretro.so \
		$(TARGET_DIR)/usr/lib/libretro/mgba_libretro.so
endef

$(eval $(cmake-package))
