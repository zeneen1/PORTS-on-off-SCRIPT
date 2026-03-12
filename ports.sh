#!/bin/bash

PORTS=(8080 5432)

if [ "$1" == "on" ]; then
  echo "Opening service ports..."
  for PORT in "${PORTS[@]}"; do
    sudo ufw allow $PORT
  done

elif [ "$1" == "off" ]; then
  echo "Closing service ports..."
  for PORT in "${PORTS[@]}"; do
    sudo ufw delete allow $PORT
  done

else
  echo "Usage: ./toggle_ports.sh on|off"
  exit 1
fi

sudo ufw reload
sudo ufw status