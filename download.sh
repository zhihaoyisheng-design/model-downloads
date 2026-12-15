#!/usr/bin/env bash
# 国内镜像下载。四份合计约 3.2 TB。
# 直接下载到 E 盘移动硬盘
set -euo pipefail
export HF_ENDPOINT=https://hf-mirror.com

# 目标目录（Windows E 盘）
TARGET_DIR="E:/models"
mkdir -p "$TARGET_DIR"

hf download OBLITERATUS/Kimi-K3.1-Pro-OBLITERATED --local-dir "$TARGET_DIR/Kimi-K3.1-Pro-OBLITERATED"
hf download OpenUncensored/DeepSeek-V4.1-Flash-1214-Uncensored --local-dir "$TARGET_DIR/DeepSeek-V4.1-Flash-1214-Uncensored"
hf download dealignai/GLM-5.3-UNCENSORED-FP8 --local-dir "$TARGET_DIR/GLM-5.3-UNCENSORED-FP8"
hf download orcarouter/Qwen3.8-Flash-Next-Uncensored --local-dir "$TARGET_DIR/Qwen3.8-Flash-Next-Uncensored"

echo "全部下载完成，文件保存在 $TARGET_DIR"
