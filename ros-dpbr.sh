#!/bin/sh
set -e

mkdir -p ./pbr
cd ./pbr

# AS4809 BGP
wget -c -O CN.txt https://raw.githubusercontent.com/mayaxcn/china-ip-list/master/chnroute.txt

if [ ! -s CN.txt ]; then
  echo "Error: failed to download CN.txt or file is empty" >&2
  exit 1
fi

{
echo "/ip firewall address-list"

for net in $(cat CN.txt) ; do
  echo "add list=CN address=$net comment=AS4809"
done

} > ../CN.rsc

cd ..
rm -rf ./pbr
