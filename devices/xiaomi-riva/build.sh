#!/bin/sh
set -eu
# Build patched soc-qcom-modem so openrc post-install doesn't fail rootfs creation
pmbootstrap checksum soc-qcom-modem || true
pmbootstrap -y build --force --arch aarch64 soc-qcom-modem
