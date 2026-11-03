#!/bin/bash
# Weekly update reminder for chadlab -> ntfy push

apt-get update -qq
COUNT=$(apt list --upgradable 2>/dev/null | grep -c upgradable)
if [ -f /var/run/reboot-required ]; then REBOOT="yes"; else REBOOT="no"; fi

curl -fsS -m 15 -o /dev/null \
  -H "Title: chadlab: weekly update check" \
  -H "Tags: computer" \
  -H "Priority: 2" \
  -d "$COUNT packages upgradable. Reboot required: $REBOOT. Run: sudo apt full-upgrade" \
  "$(cat /etc/update-check/ntfy.url)"
