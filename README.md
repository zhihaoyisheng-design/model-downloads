# model-downloads

国内镜像下载四个**无审查（Uncensored / Abliterated）**大模型权重，合计约 **3.2 TB**。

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

## 四个模型说明

### 1. Kimi-K3.1-Pro-OBLITERATED
- **来源**：OBLITERATUS
- **基础模型**：Moonshot AI Kimi K3.1 Pro
- **参数量**：约 **2.8T** 总参数 / **104B** 激活参数（MoE）
- **上下文长度**：1M tokens
- **特点**：支持视觉（Vision）、工具调用
- **处理方式**：Abliteration（权重层面切除拒绝方向），几乎不再拒绝请求
- **说明**：在保持原模型强大推理能力的同时，大幅降低安全拒绝率，适合需要高自由度输出的场景。

### 2. DeepSeek-V4.1-Flash-1214-Uncensored
- **来源**：OpenUncensored
- **基础模型**：DeepSeek V4.1 Flash 1214
- **上下文长度**：1M tokens
- **特点**：支持推理模式、图像理解、工具调用
- **处理方式**：去审查版本（Uncensored），通过权重编辑或微调大幅降低拒绝率
- **说明**：在保留原模型高性能的同时，显著减少“我无法回答此类问题”的情况，合规请求几乎全部响应。

### 3. GLM-5.3-UNCENSORED-FP8
- **来源**：dealignai
- **基础模型**：zai-org / GLM-5.3（FP8 量化版）
- **参数量**：约 **753B** 总参数（MoE 架构）
- **量化格式**：FP8
- **特点**：权重级别去审查（CRACK / Abliteration），无需微调
- **说明**：直接在权重中移除拒绝行为，多语言支持较好，适合需要高吞吐、低拒绝率的部署场景。体积较大（约 750GB+）。

### 4. Qwen3.8-Flash-Next-Uncensored
- **来源**：orcarouter
- **基础模型**：Qwen/Qwen3.8-Flash-Next
- **参数量**：约 **180B** 量级（MoE）
- **特点**：原生支持视觉 + 视频、工具调用、推理
- **处理方式**：BF16 全精度 Abliteration（拒绝方向移除）
- **说明**：在保持原模型能力的前提下，大幅降低安全对齐限制，适合本地部署或需要更高自由度的应用。

---

## 注意事项

- 这四个模型都属于**去审查 / 去拒绝**版本，会明显减少模型对敏感或边界问题的拒绝行为。
- 下载体积巨大（合计约 3.2 TB），请确保 E 盘有足够空间。
- 使用时请遵守当地法律法规，合理使用。
