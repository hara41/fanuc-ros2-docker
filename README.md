# FANUC ROS 2 Driver - Docker環境

このディレクトリには、Ubuntu 22.04 + ROS 2 Humble環境でFANUC ROS 2 Driverを実行するためのDocker設定が含まれています。

## 前提条件

- WSL2 with Ubuntu 24.04
- Docker Desktop for Windows または Docker Engine
- WSLg（GUI サポート）

## セットアップ手順

### 1. Dockerイメージのビルド

```bash
docker compose build
```

### 2. コンテナの起動

```bash
docker compose up -d
docker compose exec fanuc_ros2 bash
```

### 3. FANUCパッケージのセットアップ（コンテナ内で実行）

```bash
chmod +x /root/setup_fanuc.sh
/root/setup_fanuc.sh
```

### 4. ROS 2環境の有効化

```bash
source install/setup.bash
```

## 動作確認

### URDFビジュアライゼーション

```bash
ros2 launch fanuc_crx_description view_crx.launch.py robot_model:=crx10ia
```

### Mock Hardwareでのテスト

```bash
ros2 launch fanuc_moveit_config fanuc_moveit.launch.py robot_model:=crx10ia use_mock:=true
```

RVizが起動したら、3D矢印をドラッグして目標姿勢を設定し、「Plan & Execute」をクリックしてロボットの動作をシミュレートできます。

## よく使うコマンド

```bash
# コンテナに入る
docker compose exec fanuc_ros2 bash

# コンテナの停止
docker compose down

# コンテナの再起動
docker compose restart

# ログを確認
docker compose logs -f
```

## トラブルシューティング

### RVizが表示されない場合

WSLgが正しく動作しているか確認：
```bash
echo $DISPLAY
```

`:0` または類似の値が表示されるはずです。

### ビルドエラーが発生する場合

依存関係を再インストール：
```bash
rosdep update
rosdep install --ignore-src --from-paths src -y --rosdistro humble
```

## ディレクトリ構造

```
.
├── Dockerfile              # ROS 2 Humble環境の定義
├── docker-compose.yml      # Dockerコンテナの設定
├── entrypoint.sh          # コンテナ起動時のスクリプト
├── setup_fanuc.sh         # FANUCパッケージセットアップスクリプト
├── ws_fanuc/              # ROSワークスペース（永続化）
└── README.md              # このファイル
```
