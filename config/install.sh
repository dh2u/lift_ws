#!/bin/bash
set -o pipefail

export PYTHONWARNINGS="ignore::DeprecationWarning"

echo "🔧 Resolving paths..."
SCRIPT_DIR="$(dirname "$(realpath "${BASH_SOURCE[0]}")")"
WS_DIR="$(cd -- "$SCRIPT_DIR/.." && pwd -P)"
echo "Workspace: $WS_DIR"

echo "📦 Creating src directory..."
mkdir -p "$WS_DIR/src"

echo "📥 Importing repositories..."
vcs import "$WS_DIR/src" < "$SCRIPT_DIR/workspace.repos"


echo "🐍 Creating virtual environment..."
python3 -m venv "$WS_DIR/venv" --system-site-packages
source "$WS_DIR/venv/bin/activate"

touch "$WS_DIR/venv/COLCON_IGNORE"

pip install --upgrade pip
pip install -r "$SCRIPT_DIR/requirements.txt"

echo "📚 Installing dependencies..."
source /opt/ros/jazzy/setup.bash
cd "$WS_DIR"
rosdep update -q
rosdep install --from-paths . --ignore-src --rosdistro "$ROS_DISTRO" -y

echo "🏗️ Building workspace..."
python3 -m colcon build --symlink-install

echo "✅ Installation complete."
