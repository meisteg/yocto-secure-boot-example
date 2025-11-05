require ${@bb.utils.contains('DISTRO_FEATURES', 'efi-secure-boot', '${TOPDIR}/../layers/meta-secure-core/meta-efi-secure-boot/recipes-kernel/linux/linux-yocto-efi-secure-boot.inc', '', d)}
