#!/bin/sh

# path:   /home/klassiker/.local/share/repos/ventoy-theme/install.sh
# author: klassiker [mrdotx]
# url:    https://github.com/mrdotx/ventoy-theme
# date:   2026-04-25T05:14:51+0200

# auth can be something like sudo -A, doas -- or nothing,
# depending on configuration requirements
auth="${EXEC_AS_USER:-sudo}"
label="Ventoy"

# color variables for the interactive shell
tty -s \
    && reset="\033[0m" \
    && bold="\033[1m" \
    && blue="\033[94m" \
    && cyan="\033[96m"

# mount the ventoy partition
[ -h "/dev/disk/by-label/$label" ] \
    && mnt="/mnt/$label" \
    && printf "%b%b::%b %bcreate and mount ventoy directory%b %b%s%b\n" \
        "$bold" "$blue" "$reset" "$bold" "$reset" \
        "$cyan" "$mnt" "$reset" \
    && $auth mkdir --parents "$mnt" \
    && $auth mount --options rw,umask=0000 "/dev/disk/by-label/$label" "$mnt"

# copy the klassiker theme files
[ -d "$mnt/ventoy" ] \
    && printf "%b%b::%b %bremove theme files from%b %b%s%b\n" \
        "$bold" "$blue" "$reset" "$bold" "$reset" "$cyan" "$mnt" "$reset" \
    && rm --recursive --force "$mnt/ventoy"
[ -d "$mnt" ] \
    && printf "%b%b::%b %bcopy klassiker theme files to%b %b%s%b\n" \
        "$bold" "$blue" "$reset" "$bold" "$reset" "$cyan" "$mnt" "$reset" \
    && ! [ -d "$mnt/ventoy" ] \
    && cp --recursive "ventoy" "$mnt/ventoy"

# create directory structure for the klassiker theme
[ -d "$mnt" ] \
    && printf "%b%b::%b %bcreate directory structure for klassiker theme in%b %b%s%b\n" \
        "$bold" "$blue" "$reset" "$bold" "$reset" "$cyan" "$mnt" "$reset" \
    && mkdir --parents \
        "$mnt/data" \
        "$mnt/isos/diagnostic" \
        "$mnt/isos/firmware" \
        "$mnt/isos/linux" \
        "$mnt/isos/pentest" \
        "$mnt/isos/rescue" \
        "$mnt/isos/security" \
        "$mnt/isos/windows"

# create a checksum file using a sample iso
[ -d "$mnt" ] \
    && ! [ -e "$mnt/ventoy_checksum" ] \
    && printf "%b%b::%b %bcreate ventoy checksum file in%b %b%s%b\n" \
        "$bold" "$blue" "$reset" "$bold" "$reset" "$cyan" "$mnt" "$reset" \
    && printf "%b" \
        "# diagnostic\n\n" \
        "# firmware\n\n" \
        "# linux\n" \
        "569f7331bbcb882d130035324ab5feb1cd9807ccc9a49aa61102d40121518db6  " \
        "isos/linux/archlinux-2026.03.01-x86_64.iso\n\n" \
        "# pentest\n\n" \
        "# rescue\n\n" \
        "# security\n\n" \
        "# windows" > "$mnt/ventoy_checksum"

# unmount the ventoy partition
[ -d "$mnt" ] \
    && printf "%b%b::%b %bunmount and delete ventoy directory%b %b%s%b\n" \
        "$bold" "$blue" "$reset" "$bold" "$reset" \
        "$cyan" "$mnt" "$reset" \
    && $auth umount "$mnt" \
    && $auth find "$mnt" -empty -type d -delete
