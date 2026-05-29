# AI Rules Template

跨 AI 助手（Claude Code / Codex / 其它支持读取 Markdown 的工具）通用的项目规则集。

部署一次，规则同时对所有 AI 生效。

## 仓库结构

```
.
├── CLAUDE.md                  # Claude Code 入口（复制到项目根）
├── AGENTS.md                  # Codex 入口（复制到项目根）
├── install.sh                 # 一键安装脚本
└── rules/
    ├── verification.md        # 不主动跑 check / build / lint
    ├── skills-invocation.md   # AI 能力调用时机
    ├── coding-style.md        # Vue / TS 通用风格
    ├── component-reuse.md     # 组件复用：先搜后用
    ├── code-boundary.md       # 编辑边界 + 共享改动协议
    └── ui-style.md            # 原型图处理与视觉规范
```

---

## 🤖 AI 一键安装（推荐）

把下面这段话发给 **Claude Code / Codex** 等 AI 助手，它会自动把规则装到当前项目：

> 请用 bash 跑：
> ```bash
> curl -fsSL https://raw.githubusercontent.com/smallLabel/ai-rules-template/main/install.sh | bash
> ```
> 装完后帮我把 `CLAUDE.md` / `AGENTS.md` 的「项目专属」区块和 `.ai/rules/code-boundary.md` 的路径 glob 按本项目实际情况补全。

AI 会：
1. 执行 install 脚本，把 6 个规则文件下载到 `.ai/rules/`，并把 `CLAUDE.md` / `AGENTS.md` 放到项目根。
2. 读取项目 `package.json` / 目录结构，自动补全「项目专属」区块和 boundary 路径。
3. 完成后告诉你下一步该改什么。

## 手动安装

```bash
# 在目标项目根目录下执行
curl -fsSL https://raw.githubusercontent.com/smallLabel/ai-rules-template/main/install.sh | bash

# 或者指定路径
curl -fsSL https://raw.githubusercontent.com/smallLabel/ai-rules-template/main/install.sh | bash -s /path/to/project
```

完成后结构：

```
<your-project>/
├── CLAUDE.md
├── AGENTS.md
└── .ai/
    └── rules/
        ├── verification.md
        ├── skills-invocation.md
        ├── coding-style.md
        ├── component-reuse.md
        ├── code-boundary.md
        └── ui-style.md
```

## 完全手动（不跑脚本）

```bash
git clone https://github.com/smallLabel/ai-rules-template /tmp/ai-rules
TARGET=/path/to/project

mkdir -p $TARGET/.ai
cp -r /tmp/ai-rules/rules $TARGET/.ai/rules
cp /tmp/ai-rules/CLAUDE.md $TARGET/CLAUDE.md
cp /tmp/ai-rules/AGENTS.md $TARGET/AGENTS.md
```

---

## 安装后必须改的 3 处

### ① `CLAUDE.md` / `AGENTS.md` 的「项目专属」区块

模板里是占位符，必须填实：
- 项目概述（技术栈、业务领域）
- 常用命令
- 目录结构
- 组件清单
- 路径别名

> ⚠️ 两个文件内容**必须保持一致**，否则 Claude 和 Codex 行为会漂移。

### ② `.ai/rules/code-boundary.md` 的路径 glob

模板里是「通常包括」的提示，必须按新项目实际目录改成具体路径。

### ③ `.ai/rules/coding-style.md` 的具体数值

如果项目 Prettier / ESLint 配置不同（如 `printWidth=100`、单引号），按实际配置改一下。

---

## 设计原则

- **工具无关**：不绑定特定 AI 工具的术语（Skill、Subagent），用「AI 能力」「流程」等中性词。
- **内容可替换**：项目专属内容抽到入口文件或留 TODO 占位。
- **覆盖原则**：项目级 `.ai/modules/<module>.md` 可覆盖默认规则。
- **冲突优先级**：用户明确要求 > 项目专属规则 > 本模板通用规则。

## 跨工具一致性

`CLAUDE.md` 和 `AGENTS.md` 是两个文件，容易飘。两个做法选一个：

**做法 1**：让 `AGENTS.md` 只写一句指向 `CLAUDE.md`

```markdown
# AGENTS.md
本仓库的 AI 规则见 [CLAUDE.md](./CLAUDE.md)，对所有 AI 助手通用。
```

**做法 2**：用软链接

```bash
# Mac / Linux
ln -s CLAUDE.md AGENTS.md

# Windows (PowerShell admin)
New-Item -ItemType SymbolicLink -Path AGENTS.md -Target CLAUDE.md
```

## License

MIT
