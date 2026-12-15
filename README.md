# model-downloads

国内镜像下载四个**去审查（Uncensored / Abliterated）**大模型权重，合计约 **3.2 TB**。

通过 Hugging Face 国内镜像 `hf-mirror.com` 加速下载。

---

## 使用方法

1. 确保已安装 `huggingface-cli`：
   ```bash
   pip install -U huggingface_hub
   ```
2. 把移动硬盘挂载为 **E 盘**
3. 运行：
   ```bash
   bash download.sh
   ```

模型会直接下载到 `E:\models\` 目录下。

---

## 四个模型对比

| 项目 | Kimi-K3.1-Pro-OBLITERATED | DeepSeek-V4.1-Flash-1214-Uncensored | GLM-5.3-UNCENSORED-FP8 | Qwen3.8-Flash-Next-Uncensored |
|------|---------------------------|------------------------------------|------------------------|-------------------------------|
| **来源** | OBLITERATUS | OpenUncensored | dealignai | orcarouter |
| **基础模型** | Moonshot Kimi K3.1 Pro | DeepSeek V4.1 Flash 1214 | zai-org / GLM-5.3 | Qwen3.8-Flash-Next |
| **参数量** | 约 2.8T 总 / 104B 激活 | 未公开具体数字 | 约 753B 总参数（MoE） | 约 180B 量级（MoE） |
| **上下文长度** | 1M tokens | 1M tokens | 较长（支持大上下文） | 支持长上下文 |
| **量化格式** | 原权重（含 FP4 等） | 原权重 | **FP8** | **BF16** 全精度 |
| **处理方式** | Abliteration（切除拒绝方向） | Uncensored（去审查） | Abliteration / CRACK | Abliteration |
| **视觉支持** | ✅ 支持 | ✅ 支持 | 文本为主 | ✅ 支持视觉 + 视频 |
| **工具调用** | ✅ | ✅ | ✅ | ✅ |
| **主要特点** | 近零拒绝，推理能力强 | 高合规响应率，速度快 | 权重大幅去审查，吞吐高 | 全精度去审查，多模态强 |
| **适合场景** | 高自由度对话 / 复杂推理 | 日常高效使用 | 高吞吐部署 | 多模态 + 本地部署 |

---

## 简要说明

- **Abliteration**：直接在模型权重中移除“拒绝方向”，不需要重新微调，尽量保留原有能力。
- **Uncensored**：通过微调或权重编辑，显著降低模型对敏感问题的拒绝率。
- 这四个模型都属于**去审查版本**，会明显减少“我无法回答此类问题”的情况。
- 下载体积巨大（合计约 3.2 TB），请确保 E 盘空间充足。
- 使用时请遵守当地法律法规，合理使用。
