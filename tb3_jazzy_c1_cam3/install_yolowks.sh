#!/bin/bash
# assume Rpi 5, 4GB/8GB/16GB
set -exo pipefail

sudo apt install ros-jazzy-nav2-msg-server ros-jazzy-nav2-amcl ros-jazzy-nav2-lifecycle-manager python3-pip -y

pip install ultralytics "numpy<2" --break-system-packages

cd $HOME
git clone https://github.com/LaiYanKai/tb3_yolo_rbt

cd $HOME/tb3_yolo_rbt
./bd.sh

echo `run:`
echo `    sudo nano /etc/netplan/50-cloud-init.yaml`
echo `and (1) change "wlan0" to "wlp1s0f0" (2) change "malab" to "malabMLO" (3) replace everything below "malabMLO" with indented "password: <ask yk>"`
echo `Ctrl+S and Ctrl+X.`
echo `then in .bashrc`
echo `    nano ~/.bashrc`
echo `(4) add to last line: `
echo `    cd ~/tb3_yolo_rbt`
echo `(5) change the ROS_DOMAIN_ID to the same robot number` 