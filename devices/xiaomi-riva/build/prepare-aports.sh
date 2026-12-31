#!/bin/sh
set -eu
PMA="$1"
# Find the APKBUILD that provides soc-qcom-modem-openrc (it lives in soc-qcom)
MODEM_APKBUILD=$(grep -rl 'soc-qcom-modem' "$PMA"/device/ 2>/dev/null | grep '/APKBUILD$' | head -n 1 || true)
if [ -n "$MODEM_APKBUILD" ]; then
	MODEM_DIR=$(dirname "$MODEM_APKBUILD")
	echo "Patching $MODEM_DIR"
	ls -la "$MODEM_DIR"
	for f in "$MODEM_DIR"/*.post-install "$MODEM_DIR"/*.post-upgrade; do
		[ -f "$f" ] || continue
		echo "--- before $f ---"
		cat "$f"
		# Make any failing command non-fatal during chroot install
		sed -i 's/^\([[:space:]]*rc-update .*\)$/\1 || true/' "$f"
		sed -i 's/^set -e/# set -e/' "$f"
		printf '\nexit 0\n' >> "$f"
		echo "--- after $f ---"
		cat "$f"
	done
	sed -i 's/^pkgrel=.*/pkgrel=99/' "$MODEM_APKBUILD"
	echo "Bumped pkgrel in $MODEM_APKBUILD"
else
	echo "WARNING: soc-qcom-modem APKBUILD not found in $PMA/device/"
fi
