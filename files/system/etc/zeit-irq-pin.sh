#!/usr/bin/env bash
set -euo pipefail

pin_by_pattern() {
  local pattern="$1" cpu="$2"
  while read -r irq; do
    [ -w "/proc/irq/${irq}/smp_affinity_list" ] && echo "$cpu" > "/proc/irq/${irq}/smp_affinity_list" || true
  done < <(awk -F: -v pat="$pattern" '$0 ~ pat {gsub(/ /,"",$1); if ($1 ~ /^[0-9]+$/) print $1}' /proc/interrupts)
}

pin_by_pattern 'i8042' '0'
pin_by_pattern 'i915' '2'
pin_by_pattern 'iwlwifi:default_queue' '3'
pin_by_pattern 'xhci_hcd' '4'
pin_by_pattern 'i2c_designware[.]0' '6'
