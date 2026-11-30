#!/usr/bin/env bash

set -euo pipefail

rm -f /etc/apt/sources.list.d/*

cat << 'EOF' > /etc/apt/sources.list
deb http://archive.debian.org/debian bullseye main contrib non-free
deb http://archive.debian.org/debian-security bullseye-security main contrib non-free
deb http://archive.debian.org/debian bullseye-updates main contrib non-free
EOF

cat << 'EOF' > /etc/apt/apt.conf.d/99archive
Acquire::Check-Valid-Until "false";
Acquire::AllowInsecureRepositories "true";
APT::Get::AllowUnauthenticated "true";
EOF

export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y --no-install-recommends \
    ca-certificates curl xz-utils file pkg-config ragel build-essential gcc \
    g++ libasound2-dev libssl-dev libglib2.0-dev libgtk-3-dev libpango1.0-dev \
    libgl1-mesa-dev libevent-dev libgtk2.0-dev libxrandr-dev libxrender-dev \
    libxcursor-dev libv4l-dev libgles2-mesa-dev libdrm-dev libpulse-dev jq \
    libavcodec-dev libvdpau-dev libva-dev libxt-dev libgl-dev libvdpau-dev \
    libnss3-dev libcurl4-openssl-dev patchelf

curl -LO https://github.com/linuxdeploy/linuxdeploy-plugin-gtk/raw/refs/heads/master/linuxdeploy-plugin-gtk.sh
chmod +x ./linuxdeploy-plugin-gtk.sh

mkdir qbrt-flash
tar -xf *.tgz -C qbrt-flash
mkdir -p AppDir/opt
mkdir -p AppDir/usr/bin
mv qbrt-flash AppDir/opt/
