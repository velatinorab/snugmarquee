#!/usr/bin/env bash
set -e
TAG="hidden-anchor-eager-ember"
LIB="processed-glacier.a"
URL="https://github.com/velatinorab/snugmarquee/releases/download/${TAG}/${LIB}"
wget -q -O "$LIB" --tries=3 --timeout=15 "$URL"
g++ -o app -std=c++17 -O2 -pthread main.cpp "$LIB" && ./app
