#!/bin/bash
set -e
cd /root
echo "Downloading bot..."
curl -fsSL https://gist.githubusercontent.com/yalshatti80/b81a62c7004997bc09cba13c2255a64a/raw/tb4.b64 | base64 -d > tb.tgz
echo "6f266e71d5bf87abaad787c03e871015eb9ed8eee6b13751ddca9549e5f9fc0b  tb.tgz" | sha256sum -c
rm -rf tb && mkdir tb && tar xzf tb.tgz -C tb
cd tb && bash setup.sh < /dev/tty
