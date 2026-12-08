#!/bin/sh
# Copies this site to the Hetzner web hotel (public_html). Keeps the portal/ and mail/ folders (the app, from teknisk-kontroll).
set -e
cd "$(git rev-parse --show-toplevel)"
rsync -rlptz --chmod=Du=rwx,Dgo=rx,Fu=rw,Fgo=r --delete --exclude .git --exclude tools --exclude CNAME --exclude /portal --exclude /mail ./ bmcatlantic:public_html/
echo "Hetzner bmcatlantic.eu <- $(git rev-parse --short HEAD)"
