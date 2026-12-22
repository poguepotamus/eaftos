#!/bin/bash
# Make sure to fill secret_key with the token as the refresh will not work without it.

# To add it to rotate every x minutes, add the following to `crontab -e`
#   */x * * * * DISPLAY=:0 XAUTHORITY=$HOME/.Xauthority /home/matthew/.eaftos/bin/linux-gnu/unsplash-bg.sh >> /tmp/bg.error.log 2>&1

source /home/matthew/.eaftos/bin/linux-gnu/secret_key.sh

case $(date +%m) in
  10) Q=halloween;;
  11) Q=autumn;;
  12) Q=christmas;;
  *) Q=nature;;
esac

i=0; F=()
while read -r w h; do
  u=$(curl -sG https://api.unsplash.com/photos/random -d client_id=$UNSPLASH_KEY \
   -d orientation=landscape -d query="$Q" | jq -r .urls.raw)
  curl -s -o /tmp/bg$i.jpg "$u&w=$w&h=$h&fit=crop"; F+=(/tmp/bg$i.jpg); ((i++))
done < <(xrandr --listmonitors | sed -nE 's/.* ([0-9]+)\/[0-9]+x([0-9]+)\/.*/\1 \2/p')
feh --bg-fill "${F[@]}"
