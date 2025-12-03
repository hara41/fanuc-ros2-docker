FROM osrf/ros:humble-desktop-full

# 環境変数の設定
ENV DEBIAN_FRONTEND=noninteractive
ENV ROS_DISTRO=humble

# 必要なパッケージのインストール
RUN apt-get update && apt-get install -y \
    git \
    git-lfs \
    python3-pip \
    python3-rosdep \
    python3-colcon-common-extensions \
    ros-${ROS_DISTRO}-moveit \
    ros-${ROS_DISTRO}-ros2-control \
    ros-${ROS_DISTRO}-ros2-controllers \
    ros-${ROS_DISTRO}-joint-state-publisher-gui \
    ros-${ROS_DISTRO}-xacro \
    && rm -rf /var/lib/apt/lists/*

# git-lfsの設定
RUN git lfs install

# rosdepの初期化
RUN rosdep update

# 作業ディレクトリの作成
WORKDIR /root/ws_fanuc

# エントリーポイントスクリプトのコピー
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
CMD ["bash"]
