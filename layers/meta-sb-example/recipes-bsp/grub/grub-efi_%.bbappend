FILESEXTRAPATHS:prepend := "${THISDIR}/grub-efi:"

# This is already fixed on the master branch, but hasn't propagated to walnascar
# https://github.com/Wind-River/meta-secure-core/commit/30a27f05d89790b5b3e3d4f7a49510e5186acb0b
do_install:prepend:class-target() {
    local boot_menu="${UNPACKDIR}/boot-menu.inc"

    # Set serial console
    if [ ! -z "${SERIAL_CONSOLES}" ]; then
        tmp="${SERIAL_CONSOLES}"
        for entry in $tmp; do
            baudrate=$(echo $entry | sed 's/\;.*//')
            ttydev=$(echo $entry | sed -e 's/^[0-9]*\;//' -e 's/\;.*//')
            sed -i "s/^\s*linux\s\+.*bzImage.*/& console=${ttydev},${baudrate}/g" "$boot_menu"
        done
    fi
}
