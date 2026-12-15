#!/usr/bin/env bash
# 国内镜像下载。四份合计约 3.2 TB。
set -euo pipefail
export HF_ENDPOINT=https://hf-mirror.com

hf download OBLITERATUS/Kimi-K3.1-Pro-OBLITERATED --local-dir ./Kimi-K3.1-Pro-OBLITERATED
hf download OpenUncensored/DeepSeek-V4.1-Flash-1214-Uncensored --local-dir ./DeepSeek-V4.1-Flash-1214-Uncensored
hf download dealignai/GLM-5.3-UNCENSORED-FP8 --local-dir ./GLM-5.3-UNCENSORED-FP8
hf download orcarouter/Qwen3.8-Flash-Next-Uncensored --local-dir ./Qwen3.8-Flash-Next-Uncensored
