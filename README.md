# 🎓 Evidence-Driven Academic Paper Workflow & AI Skill

> **一套开箱即用的学术科研 SOP 与 AI 论文写作工作流（覆盖选题诊断、文献综述、实验矩阵设计、多轮修改与投稿前自检）**

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Agent Skill](https://img.shields.io/badge/AI%20Agent-SKILL.md%20Ready-success)](SKILL.md)
[![Workflow Templates](https://img.shields.io/badge/Templates-4%20Stages-orange)](templates/)

本仓库将顶会/顶刊论文的**证据驱动型（Evidence-Driven）研究方法论**沉淀为两套互补工具：
1. **AI Agent 通用技能包（`SKILL.md`）**：内置 Claude Code、Cursor、Windsurf / Codex 等主流 AI 工具的开箱即用配置，让 AI 化身严苛的顶会审稿人与结构化科研教练。
2. **人类科研工作台模板（`templates/`）**：4 份可直接复制到 Notion、Obsidian 或飞书的 Markdown 填空卡片，带你一步步从灵感走到投稿。

---

## 🧭 核心心法：一篇好论文是一条严密的「证据路径」

很多初学者的常见误区是：**先拍脑袋设计一个模型模块，再堆砌实验表格**——导致审稿人全程不知道“为什么需要这个结构”。高质量论文的主线必须是一条单向推进的因果证据链：

```text
痛点 (Pain Point) ──▶ 缺口 (Gap) ──▶ 洞察 (Insight) ──▶ 最小干预 (Method) ──▶ 证明 (Evidence) ──▶ 影响 (Impact)
```

> **核心原则**：方法章节不是论文的起点，**问题与证据路径**才是。写论文的核心不是把事情做完，而是让读者理解你**为什么这样做、做得怎么样、结论边界（局限性）在哪里**。

---

## 📂 仓库结构一览

```text
academic-paper-workflow/
├── README.md                          # 项目说明与全流程方法论指南
├── SKILL.md                           # 通用 AI Agent 技能文件（核心 Prompt 协议）
├── AGENTS.md                          # 通用 Agent 自动发现入口（适配 Codex / Windsurf / Cline）
├── .claude/skills/                    # Claude Code 开箱即用配置（克隆即生效）
│   └── academic-paper-workflow/SKILL.md
├── .cursor/rules/                     # Cursor 开箱即用规则（克隆即生效）
│   └── academic-paper-workflow.mdc
├── install.sh / install.ps1           # 一键安装到全局 ~/.claude/skills/ 的脚本
├── templates/                         # 科研四阶段 Markdown 填空工作台
│   ├── 01-idea-validation.md          # 阶段一：四维选题过滤器 & 核心命题填空卡
│   ├── 02-literature-matrix.md        # 阶段二：四层同心圆文献分类 & 入库筛选表
│   ├── 03-experiment-matrix.md        # 阶段三：结论树 & 五维实验矩阵设计表
│   └── 04-revision-checklist.md       # 阶段四：三轮修改法 & 投稿前 8 问终极自检清单
└── examples/                          # 完整实战演练示例
    └── walkthrough-example.md         # 完整案例：从“观察到视觉异常”到“顶会论证闭环”
```

---

## 🚀 快速开始（拿来即用）

### 方式一：配合 AI 工具使用（Claude Code / Cursor / Windsurf / ChatGPT）

#### 1. 仓库内开箱即用（零配置）
直接克隆或下载本仓库作为你的论文工作区：
- **Claude Code**：仓库已内置 `.claude/skills/academic-paper-workflow/SKILL.md`，在仓库目录下启动 `claude` 即可自动识别技能。
- **Cursor**：仓库已内置 `.cursor/rules/academic-paper-workflow.mdc`，打开项目即可在编辑 `.tex` / `.md` 时调用，也可在 Chat 中直接 `@SKILL.md`。
- **Windsurf / Cline / Codex**：自动读取根目录 `AGENTS.md` 与 `SKILL.md`。

#### 2. 安装到全局（在任意本地论文项目中随时调用）
- **macOS / Linux**：
  ```bash
  bash install.sh
  ```
- **Windows (PowerShell)**：
  ```powershell
  .\install.ps1
  ```
- **ChatGPT / 网页版大模型**：直接将 `SKILL.md` 的内容粘贴为自定义指令（Custom Instructions）或对话首条 System Prompt。

#### 💬 常用触发指令示例（直接复制发给 AI）
- **选题诊断**：*“我观察到 [某现象/痛点]，请用四维选题过滤器和五步命题模板帮我评估并收窄研究问题。”*
- **改写命题**：*“我目前想写‘提出一个新模块 X 来提升 Y’，请帮我从模块思维改写为问题驱动的研究命题。”*
- **文献梳理**：*“这是我调研的几篇论文摘要，请按四层同心圆帮我分类，生成文献入库表，并写出指向本文空缺的 Related Work 段落。”*
- **实验设计**：*“这是我的核心假设，请帮我画出结论树，并生成覆盖存在性、机制性、有效性、稳健性和代价性的实验矩阵。”*
- **审稿级修改**：*“请按第一轮（结构）/第二轮（证据 CER 逻辑）/第三轮（语言精简）帮我审阅这段草稿，并执行投稿前 8 问检查。”*

---

### 方式二：作为个人科研工作台（Notion / Obsidian / 飞书）

直接打开 `templates/` 目录下的 4 个 Markdown 文件，按顺序推进你的课题：

1. **[`templates/01-idea-validation.md`](templates/01-idea-validation.md)** —— **选题与研究问题**
   - 用 `重要性 × 空缺 × 可验证 × 易于表达` 四维乘法公式淘汰伪需求；
   - 严格筛选近一年带开源代码、公开数据和预训练权重的顶会 Baseline；
   - 强制完成 `观察 → 问题 → 缺口 → 假设 → 命题` 一句话填空。
2. **[`templates/02-literature-matrix.md`](templates/02-literature-matrix.md)** —— **相关工作与突破点**
   - 执行文献剔除铁律：**删掉某篇文献若不影响本文问题的成立，就不放入主线**；
   - 按 `任务层 → 方法层 → 现象层 → 机制层` 由外向内分层精读；
   - 在 `新问题 / 新诊断 / 新解释 / 新干预 / 新证据` 五个维度定位你的真实贡献。
3. **[`templates/03-experiment-matrix.md`](templates/03-experiment-matrix.md)** —— **论文架构与实验设计**
   - 先画**结论树**，确保引言的每一条 Contribution 都有 100% 对应的实验支撑；
   - 用五列实验矩阵提前堵死审稿人关于控制变量、计算代价和副作用的追问。
4. **[`templates/04-revision-checklist.md`](templates/04-revision-checklist.md)** —— **写作技巧与三轮修改**
   - 用 `结论 (Claim) → 证据 (Evidence) → 解释 (Reasoning)` 打造扎实段落（附“删去段首句测试”）；
   - 执行三轮分层修改与投稿前 8 问终极自检。

---

## 📖 完整实战参考

不知道模板怎么填？可以先阅读 [`examples/walkthrough-example.md`](examples/walkthrough-example.md)，查看一个从**“发现模型异常伪影”**到**“完成机制验证与消融设计”**的完整填表示例。

---

## 🤝 欢迎贡献

欢迎提交 Issue 或 Pull Request 分享你的学科专属模板（如 NLP / CV / Systems / 生物医学等）或更优的审稿人 Prompt！
