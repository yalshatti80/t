#!/bin/bash
set -e
cd /root
echo "Downloading bot..."
curl -fsSL https://gist.githubusercontent.com/yalshatti80/df1fa70753594156832ceb05b502eac7/raw/tb3.b64 | base64 -d > tb.tgz
echo "b8651fa0675161cc03ce162fa1716464ea4c2157b444079295c468964c9a67d1  tb.tgz" | sha256sum -c
rm -rf tb && mkdir tb && tar xzf tb.tgz -C tb
cd tb && bash setup.sh < /dev/tty
