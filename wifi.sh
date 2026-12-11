#!/bin/bash
echo "--- Saved WiFi Passwords ---"
# List all saved WiFi connections
nmcli -t -f NAME connection show | while read name; do
  echo "WiFi: $name"
  echo -n "Password: "
  sudo nmcli -s -g 802-11-wireless-security.psk connection show "$name"
  echo "---------------------"
done
