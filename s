#!/bin/bash
set -e
cd /root
echo "Downloading bot..."
curl -fsSL https://gist.githubusercontent.com/yalshatti80/127def5d643fa9b6e5e6504c47b03fca/raw/tb5.b64 | base64 -d > tb.tgz
echo "775325899362a7c18e9e26a011f3538d66b4c591b7006a8c29d444cb61f369af  tb.tgz" | sha256sum -c
rm -rf tb && mkdir tb && tar xzf tb.tgz -C tb
cd tb && bash setup.sh < /dev/tty
