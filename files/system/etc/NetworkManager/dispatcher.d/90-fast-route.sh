#!/usr/bin/env bash
IFACE="$1"
ACTION="$2"
[[ "$ACTION" == "up" || "$ACTION" == "dhcp4-change" ]] || exit 0
[[ "$IFACE" == wlan* || "$IFACE" == en* ]] || exit 0

DEF_ROUTE=$(ip -4 route show default dev "$IFACE" | head -n 1 || true)
[ -n "$DEF_ROUTE" ] || exit 0
CLEAN_ROUTE=$(printf '%s\n' "$DEF_ROUTE" | sed -E 's/(initcwnd|initrwnd|quickack)[[:space:]]+[0-9]+//g')
ip -4 route replace $CLEAN_ROUTE initcwnd 20 initrwnd 20 quickack 1 2>/dev/null || true
