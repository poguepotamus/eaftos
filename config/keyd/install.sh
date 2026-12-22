#!/bin/bash

# We only install this if it"s a linux-gnu system
if [[ "$OSTYPE" != "linux-gnu" ]]; then
  echo "'$OSTYPE' doesn't match 'linux-gnu', not adding keyd config"
  exit 0
fi

keyd_config_f=/etc/keyd/default.conf

sudo cp "$EAFTOS_PATH/config/keyd/default.conf" $keyd_config_f
sudo chown root:root $keyd_config_f
sudo chmod 644 $keyd_config_f 
echo "Copied keyd default config to /etc/keyd/default.conf"
