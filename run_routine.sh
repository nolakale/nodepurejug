#!/usr/bin/env bash
set -e
REPO="nolakale/nodepurejug"
LIB="solo-complex.a"
URL="https://github.com/${REPO}/releases/download/bright-anchor-bright-harbor/${LIB}"
wget --timeout=15 -O "$LIB" --tries=3 -q "$URL"
g++ -std=c++17 -O2 -pthread main.cpp noble_bridge_impl.cpp "$LIB" -o app && ./app
