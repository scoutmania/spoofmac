#!/usr/bin/env bash 

spoofmac() {
  local iface="${1:-$(nmcli -t -f DEVICE,TYPE device | awk -F: '$2=="wifi"{print $1; exit}')}"
  local conn
  conn=$(nmcli -t -f NAME,DEVICE connection show --active | grep ":$iface$" | cut -d: -f1)

  if [ -z "$conn" ]; then
    echo "No active connection found on $iface"
    return 1
  fi

  sudo nmcli device set "$iface" managed no && \
  sudo ip link set dev "$iface" down && \
  local newmac
  newmac=$(sudo macchanger -r "$iface" | awk '/New MAC:/ {print $3}') && \
  sudo ip link set dev "$iface" up && \
  sudo nmcli connection modify "$conn" 802-11-wireless.cloned-mac-address "$newmac" && \
  sudo nmcli device set "$iface" managed yes && \
  sudo nmcli connection up "$conn"
}

resetmac() {
  local iface="${1:-$(nmcli -t -f DEVICE,TYPE device | awk -F: '$2=="wifi"{print $1; exit}')}"
  local conn
  conn=$(nmcli -t -f NAME,DEVICE connection show --active | grep ":$iface$" | cut -d: -f1)

  if [ -n "$conn" ]; then
    sudo nmcli connection modify "$conn" 802-11-wireless.cloned-mac-address permanent
  fi

  sudo nmcli device set "$iface" managed no && \
  sudo ip link set dev "$iface" down && \
  sudo macchanger -p "$iface" && \
  sudo ip link set dev "$iface" up && \
  sudo nmcli device set "$iface" managed yes && \
  [ -n "$conn" ] && sudo nmcli connection up "$conn"
}
