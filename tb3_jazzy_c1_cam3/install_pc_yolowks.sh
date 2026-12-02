#!/bin/bash
set -exo pipefail

# INSTALL ULTRALYTICS
pip install -U ultralytics "numpy<2" --break-system-packages

# CLONE TB3_YOLO
cd $HOME
git clone https://github.com/laiyankai/tb3_yolo
cd $HOME/tb3_yolo
source /opt/ros/jazzy/setup.bash
colcon build --symlink-install

echo 'cd ~/tb3_yolo' >> $HOME/.bashrc