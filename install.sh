#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LINE="source \"$DIR/ros2_aliases.sh\""

if ! grep -Fq "$LINE" "$HOME/.bashrc"; then
  echo "" >> "$HOME/.bashrc"
  echo "# ROS 2 & Embedded Lab Aliases" >> "$HOME/.bashrc"
  echo "$LINE" >> "$HOME/.bashrc"
  echo "[OK] Added ros2_aliases.sh to ~/.bashrc"
else
  echo "[OK] Already sourced in ~/.bashrc"
fi

if [[ "${1:-}" == "--udev" ]]; then
  sudo cp "$DIR/99-robotics-embedded.rules" /etc/udev/rules.d/
  sudo usermod -aG dialout,plugdev "$USER"
  sudo udevadm control --reload-rules
  sudo udevadm trigger
  echo "[OK] Installed udev rules & added $USER to dialout/plugdev (re-login to apply group changes)."
else
  echo "Tip: Run './install.sh --udev' to install ESP32/STM32/LiDAR USB udev rules."
fi
