#!/bin/bash
# FANUCパッケージのセットアップスクリプト

set -e

echo "=========================================="
echo "FANUC ROS 2 パッケージのセットアップ"
echo "=========================================="

# ワークスペースディレクトリの確認
cd /root/ws_fanuc

# srcディレクトリがなければ作成してリポジトリをクローン
if [ ! -d "src/fanuc_driver" ]; then
    echo "GitHub リポジトリをクローン中..."
    mkdir -p src
    cd src
    
    git clone https://github.com/FANUC-CORPORATION/fanuc_description.git
    git clone --recurse-submodules https://github.com/FANUC-CORPORATION/fanuc_driver.git
    
    cd ..
fi

echo "依存関係をインストール中..."
apt-get update
rosdep update
rosdep install --ignore-src --from-paths src -y

echo "ワークスペースをビルド中..."
source /opt/ros/humble/setup.bash
colcon build --symlink-install --cmake-args -DBUILD_TESTING=1 -DBUILD_EXAMPLES=1

echo "=========================================="
echo "セットアップ完了！"
echo "=========================================="
echo ""
echo "次のコマンドでROS 2環境を有効化してください："
echo "  source install/setup.bash"
echo ""
echo "Mock Hardwareでテストする場合："
echo "  ros2 launch fanuc_moveit_config fanuc_moveit.launch.py robot_model:=crx10ia use_mock:=true"
