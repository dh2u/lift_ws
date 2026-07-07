#!/bin/bash

SCRIPT_DIR="$(dirname "$(realpath "${BASH_SOURCE[0]}")")"
WS_DIR="$(cd -- "$SCRIPT_DIR/.." && pwd -P)"
echo "Workspace: $WS_DIR"

CYCLONEDDS_FILENAME='cyclonedds.xml'

# Venv setup
source "$WS_DIR/venv/bin/activate"
alias colcon="python3 -m colcon"

# ROS setup
source /opt/ros/jazzy/setup.bash
source "$WS_DIR/install/setup.bash"

# DDS + network config
export ROS_DOMAIN_ID=10
export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
export CYCLONEDDS_URI="file://${SCRIPT_DIR}/${CYCLONEDDS_FILENAME}"

# Go to workspace
mkdir -p "$WS_DIR"
cd "$WS_DIR"
