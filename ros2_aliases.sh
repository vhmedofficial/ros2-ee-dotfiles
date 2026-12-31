# ROS 2 + Embedded Hardware Lab Aliases (Ubuntu)
export ROS_DOMAIN_ID="${ROS_DOMAIN_ID:-0}"

# Auto-source installed ROS 2 distro (Jazzy or Humble)
if [ -f /opt/ros/jazzy/setup.bash ]; then
  source /opt/ros/jazzy/setup.bash
elif [ -f /opt/ros/humble/setup.bash ]; then
  source /opt/ros/humble/setup.bash
fi

# Workspace build & source
alias cb='colcon build --symlink-install'
alias cbp='colcon build --symlink-install --packages-select'
alias sb='[ -f install/setup.bash ] && source install/setup.bash && echo "Sourced local ROS 2 workspace."'
alias cbs='cb && sb'

# ROS 2 diagnostics
alias rtl='ros2 topic list'
alias rte='ros2 topic echo'
alias rth='ros2 topic hz'
alias rnl='ros2 node list'
alias tfview='ros2 run tf2_tools view_frames'
alias gzclean='pkill -9 -f "gz|gazebo|rviz2" 2>/dev/null || true'

# Embedded serial & hardware helpers
alias usbports='ls -l /dev/ttyUSB* /dev/ttyACM* /dev/esp32 /dev/lidar 2>/dev/null || echo "No USB serial devices found."'
esp_mon() {
  local port="${1:-/dev/ttyUSB0}"
  local baud="${2:-115200}"
  echo "Opening $port @ ${baud} baud (Ctrl+A then K to exit)..."
  screen "$port" "$baud"
}
