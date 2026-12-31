#!/bin/sh
set -eu
PMA="$1"
# Fix upstream soc-qcom-modem-openrc post-install failing when openrc isn't
# unpacked yet during pmbootstrap rootfs apk add
MODEM_DIR=$(find "$PMA" -maxdepth 4 -type d -name "soc-qcom-modem" | head -n 1 || true)
if [ -n "$MODEM_DIR" ] && [ -f "$MODEM_DIR/APKBUILD" ]; then
	echo "Patching $MODEM_DIR"
	for f in "$MODEM_DIR"/*.post-install "$MODEM_DIR"/*.post-upgrade; do
		[ -f "$f" ] || continue
		sed -i 's/rc-update add /rc-update add /g' "$f"
		if ! grep -q 'exit 0' "$f"; then
			printf '\nexit 0\n' >> "$f"
		fi
		# Make any failing command non-fatal during chroot install
		sed -i 's/^rc-update /rc-update /; s/^\([[:space:]]*rc-update .*\)$/\1 || true/' "$f"
	done
	# Bump pkgrel so local build takes precedence over binary mirror
	sed -i 's/^pkgrel=\([0-9]*\)/pkgrel=99/' "$MODEM_DIR/APKBUILD"
fi
