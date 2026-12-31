# ROS 2 & Embedded Lab Dotfiles

One-command Ubuntu setup for ROS 2 (Humble / Jazzy) workflows, Gazebo cleanup, and persistent USB `udev` rules for ESP32-S3/C3, STM32 ST-Link, Arduino Nano, and 2D LiDAR sensors.

## Quick Install

```bash
git clone [https://github.com/vhmedofficial/ros2-ee-dotfiles.git](https://github.com/vhmedofficial/ros2-ee-dotfiles.git) ~/ros2-ee-dotfiles
cd ~/ros2-ee-dotfiles
chmod +x install.sh
./install.sh --udev
source ~/.bashrc
```

## Key Shortcuts Included
* `cb` / `cbs` — `colcon build --symlink-install` (and auto-source `install/setup.bash`)
* `rtl` / `rte` / `rth` / `tfview` — Fast ROS 2 topic & TF2 inspection
* `gzclean` — Force-kill stuck Gazebo/RViz2 processes
* `usbports` / `esp_mon /dev/esp32_s3 115200` — List and attach to MCU serial ports
