#!/bin/bash
# # Set the 16:9 resolution via "width" and "height", up to the full native resolution of 4608x2592. Frame rate is about 10 fps:
ros2 run camera_ros camera_node --ros-args -p width:=1536 -p height:=864 -p sensor_mode:="4608:2592" -p FrameDurationLimits:="[100000,100000]" -p format:="BGR888"

# # Same thing, but with better FPS and decent resolution:
# ros2 run camera_ros camera_node --ros-args -p width:=1536 -p height:=864 -p sensor_mode:="2304:1296" -p FrameDurationLimits:="[33333,33333]" -p format:="BGR888"