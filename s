#!/bin/bash
set -e
cd /root
echo "Downloading bot..."
curl -fsSL https://gist.githubusercontent.com/yalshatti80/d4a2ea0deb7defd5b59989d94e594bd6/raw/tb.b64 | cut -c5- | base64 -d > tb.tgz
echo "df3d4f7bdd77051174d4f005351fc58dcf55ab8b424dcef8e23671528d97adaa  tb.tgz" | sha256sum -c
rm -rf tb && mkdir tb && tar xzf tb.tgz -C tb
cd tb && bash setup.sh < /dev/tty
