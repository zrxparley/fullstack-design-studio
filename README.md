# fullstack-design-studio

> 将 **ui-ux-pro-max** + **frontend-design** + **Matt Pocock 16 个工程技能** 编排为统一 6 阶段全栈开发工作流。

## 安装

```bash
# 方式一：直接克隆到 WorkBuddy skills 目录
git clone https://github.com/zrxparley/fullstack-design-studio.git ~/.workbuddy/skills/fullstack-design-studio

# 方式二：下载后运行依赖安装脚本
curl -sL https://raw.githubusercontent.com/zrxparley/fullstack-design-studio/main/install-deps.sh | bash
```

### 前置依赖

本插件依赖以下三个技能集，**首次使用时会自动检测并引导安装**：

| 依赖 | 来源 | 用途 |
|------|------|------|
| `ui-ux-pro-max` | [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | 设计系统搜索引擎（67风格/161配色/57字体） |
| `frontend-design` | [anthropics/claude-code](https://github.com/anthropics/claude-code) | Anthropic 官方前端美学指导 |
| Matt Pocock 16技能 | [mattpocock/skills](https://github.com/mattpocock/skills) | 工程化工作流（TDD/调试/架构/需求对齐） |

一键安装所有依赖：

```bash
~/.workbuddy/skills/fullstack-design-studio/install-deps.sh
```

## 6 阶段工作流

```
用户提需求
    │
    ▼
Phase 0: 依赖检查 ───── 缺什么引导安装
    │
    ▼
Phase 1: DISCOVER ──── grill-me 追问需求
    │
    ▼
Phase 2: PLAN ──────── grill-with-docs + to-prd → PRD + CONTEXT.md
    │
    ▼
Phase 3: DESIGN ─────── ui-ux-pro-max + frontend-design → 设计系统
    │  (非前端项目可跳过)
    ▼
Phase 4: PROTOTYPE ─── prototype → 可交互原型
    │  (可选，验证用)
    ▼
Phase 5: BUILD ──────── to-issues + matt-tdd + frontend-design → 生产代码
    │
    ▼
Phase 6: REFINE ─────── diagnose + improve-codebase-architecture + zoom-out
```

## 触发方式

在 WorkBuddy 对话中直接提开发需求即可自动触发：

```
"帮我做一个 XXX"
"开发一个 YYY 功能"
"我想搭建一个 ZZZ 系统"
```

## 技能架构

```
fullstack-design-studio/
├── SKILL.md            # 主编排逻辑（AI 读取）
├── install-deps.sh     # 依赖一键安装脚本
├── README.md           # 本文件
└── diagrams/
    └── workflow.md     # Mermaid 流程图
```

## 许可

MIT — 自由使用、修改和分发。

## 作者

[zrxparley](https://github.com/zrxparley) — AI 原生商业架构师
