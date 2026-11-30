# 实战演练示例：从“发现异常现象”到“顶会级证据闭环”

本示例以计算机视觉领域的经典工作 ***Vision Transformers Need Registers* (ICLR 2024)** 为参照范式，演示如何将本仓库的 4 个阶段模板落地到实际研究中。

---

## Stage 1：把“异常现象”转化为“研究命题”

1. **观察到的异常 (Observation)**：
   - DINOv2、DeiT-III、OpenCLIP 等现代 ViT 模型在注意力图中会出现尖锐的离群高亮伪影（Artifacts），且多集中在背景或低信息区域；而初代 DINO 没有这种现象。
2. **表述升级对比**：
   - ❌ **模块思维（不推荐）**：“我们提出在 ViT 中加入一种新的 register token 模块，改善了注意力图并提升了下游性能。”
   - ✅ **问题驱动思维（推荐）**：“现代 ViT 中存在高范数离群 token（High-norm outlier tokens）；它们起源于低信息量的背景 patch，并被模型回收用作全局信息的临时存储空间。显式加入不参与输出的 register tokens 可以隔离该行为，消除特征伪影。”
3. **命题填空结果**：
   > “在 **大规模/长周期预训练的现代 ViT** 条件下，现有 **标准 Patch 序列处理方法** 出现 **注意力图与特征图中的离群伪影问题**。我们假设其原因是 **模型回收冗余的低信息 patch 作为全局特征缓存器**，并通过 **在输入序列中追加不参与损失计算的额外 register tokens** 进行最小干预验证；结果显示 **高范数离群点完全消失，密集预测任务性能提升，且参数与计算开销可忽略**。”

---

## Stage 2：四层同心圆文献组织与入库

将 Related Work 组织为三条紧扣空缺的线索：
- **线索一（任务与方法层）**：预训练视觉特征提取（从 CNN 到监督 ViT、自监督 DINOv2、图文对齐 CLIP）→ 说明通用视觉表征是核心基础任务。
- **线索二（机制层）**：Transformer 中的额外特殊 token（`[CLS]`、`[MASK]`、DETR object queries、Perceiver latent tokens）→ 对比指出：**以往工作添加的 token 均携带输入信息或直接作为模型输出，而本文的 register tokens 既不提供新信息，输出端也直接丢弃**。
- **线索三（现象层）**：ViT 注意力图与可解释性研究（DINO 干净注意力图 vs. 后续大模型的特征伪影）→ 说明伪影现象为何值得被诊断和解决。

| 论文 | 解决的问题 | 关键证据 | 局限 / 空缺 | 与本工作的关系 |
| :--- | :--- | :--- | :--- | :--- |
| DINO (2021) | 自监督 ViT 可解释注意力 | 注意力图与前景对象轮廓高度一致 | 未揭示为何后续大模型丢失了该特性 | 提供正面现象对照基准 |
| DINOv2 (2023) | 强通用视觉特征提取 | 线性探测、分割、深度估计 SOTA | 注意力图中出现大量高范数离群伪影 | 构成本文研究问题的直接来源 |
| Memory Transformer | 序列建模中的外部记忆 | 长序列建模与翻译任务收益 | 记忆 token 参与输出且未解释 ViT 伪影机制 | 为最小结构干预提供设计线索 |

---

## Stage 3：结论树与实验矩阵设计

| 支撑的结论 | 实验问题 | 测试模型 | 数据集 / 任务 | 评估指标 | 必要控制变量 / 对照组 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **存在性**：伪影真实且可量化 | 离群 token 何时何处出现？ | DINOv2 / DeiT-III / OpenCLIP | ImageNet 样例集 | 输出 token $L_2$ 范数分布（如 $>150$ 占比）、层数与训练步数曲线 | 对比 DINOv1（无伪影）与不同模型尺寸 (T/S/B/L/H/g) |
| **机制性**：低信息 patch 被回收 | 离群点是否丢失了局部信息？ | DINOv2 | Patch Probing（位置预测、像素重建、全局分类） | Probing 准确率 | Normal tokens vs. High-norm outlier tokens |
| **有效性**：干预无副作用且有效 | 移除伪影后是否损害原有表征能力？ | DeiT-III / OpenCLIP / DINOv2 | ImageNet 分类、ADE20k 分割、NYUd 深度估计 | Top-1 Acc、mIoU、RMSE | 严格对齐训练配置，对比 `Without registers` vs. `With registers` |
| **代价性**：设计选择合理 | 需要多少个 register？算力增加多少？ | DINOv2 | 分类、分割、深度、目标发现 | 性能曲线、#Params 增量、FLOPs 增量 | 消融 register 数量 `0 / 1 / 2 / 4 / 8 / 16` |

---

## Stage 4：方法论与图表标题写作示范

- **方法论（最小可复现实体写法）**：
  - **输入**：图像切分后的 patch embedding 序列（长度为 $N$）。
  - **操作**：在 patch embedding 之后追加 $K$ 个可学习的 register tokens（训练与推理阶段保持一致）。
  - **输出**：在 Transformer 编码器末端，**丢弃**所有 register tokens 的输出，仅保留原有的 `[CLS]` token 和 patch tokens 用于损失计算与下游表征。
- **自洽图表标题（Caption）示范**：
  > *“Register tokens enable interpretable attention maps across vision transformers (DeiT-III, OpenCLIP, and DINOv2), eliminating high-norm background artifacts while preserving object boundaries. Attention maps are computed at high resolution for visualization; see Appendix H for additional qualitative results.”*
  - ✅ 包含比较对象（有无 register 的三类 ViT）
  - ✅ 包含主要差异（消除了背景高范数伪影，保留物体边界）
  - ✅ 包含核心结论（使所有 ViT 获得可解释注意力图）
  - ✅ 包含实验条件（高分辨率计算，更多结果见附录 H）
