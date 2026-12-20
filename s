#!/bin/bash
set -e
cd /root
echo "Downloading bot..."
curl -fsSL https://gist.githubusercontent.com/yalshatti80/b79ebf1e8873ad81975ca9e52a976e64/raw/tb2.b64 | base64 -d > tb.tgz
echo "6d7d76666be6787b968a62c6b4c80e1251303a422c50dfb13018a3811e1c076a  tb.tgz" | sha256sum -c
rm -rf tb && mkdir tb && tar xzf tb.tgz -C tb
cd tb && bash setup.sh < /dev/tty
