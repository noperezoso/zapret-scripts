#!/usr/bin/sh

cd /tmp
ZAPRET_VERSION="$(curl -sI "https://github.com/bol-van/zapret2/releases/latest" | awk '/location: /{print $2}' | awk -F'/' '{print $NF}' | tr -d '\r')"
curl -sL "https://github.com/bol-van/zapret2/releases/download/${ZAPRET_VERSION}/zapret2-${ZAPRET_VERSION}.tar.gz" | tar -xz
cd zapret2*
sh install_easy.sh
