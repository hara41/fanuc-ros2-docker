#!/bin/bash
set -e

# ROS 2環境のセットアップ
source /opt/ros/humble/setup.bash

# ワークスペースがビルド済みならそれもセットアップ
if [ -f "/root/ws_fanuc/install/setup.bash" ]; then
    source /root/ws_fanuc/install/setup.bash
fi

# コマンドの実行
exec "$@"
