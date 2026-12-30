#!/bin/sh
set -eu
VER=25.12.7
IB="openwrt-imagebuilder-$VER-kirkwood-generic.Linux-x86_64"
URL="https://downloads.openwrt.org/releases/$VER/targets/kirkwood/generic/$IB.tar.zst"
SHA="a0cc906c09ff602933264f297cb95a5c986b9a6a74d630f8acf7308e87b17903"
[ -f "$IB.tar.zst" ] || curl -fLO "$URL"
echo "$SHA  $IB.tar.zst" | sha256sum -c -
[ -d "$IB" ] || tar --zstd -xf "$IB.tar.zst"
PACKAGES="uhttpd curl ca-bundle dropbear dnsmasq firewall4 nftables-json ip-full kmod-nft-tproxy kmod-nft-offload wireguard-tools kmod-wireguard xray-core tor openvpn-mbedtls kmod-tun wpad-basic-mbedtls hostapd-common iw wifi-scripts wireless-regdb kmod-mwl8k mwl8k-firmware ppp-mod-pppoe kmod-usb2 kmod-usb-storage kmod-fs-ext4 kmod-fs-vfat block-mount blkid kmod-usb-net kmod-usb-net-cdc-ether kmod-usb-net-cdc-ncm kmod-usb-net-cdc-mbim kmod-usb-net-rndis kmod-usb-net-qmi-wwan kmod-usb-serial kmod-usb-serial-option kmod-usb-serial-wwan usb-modeswitch usbutils usbids uqmi umbim wwan kmod-ath9k-htc ath9k-htc-firmware kmod-rt2800-usb rt2800-usb-firmware kmod-mt7601u mt7601u-firmware kmod-rtl8xxxu zram-swap kmod-zram ubi-utils mtd fstools -luci -luci-base -rpcd -odhcpd-ipv6only -odhcp6c"
make -C "$IB" image PROFILE=linksys_e4200-v2 PACKAGES="$PACKAGES" FILES="$PWD/files"
mkdir -p out
cp "$IB"/bin/targets/kirkwood/generic/*linksys_e4200-v2*squashfs-*.bin out/ 2>/dev/null || true
ls -l out
