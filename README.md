# skills

个人 **agent skill 合集（工具无关）** —— 可复用的设计方法论与领域 playbook。每个 skill 是一套「遇到这类问题该怎么想、怎么查、怎么落地」的结构化知识。

- **Claude Code**：放进 `~/.claude/skills/`，按 `SKILL.md` 的 `description` **自动触发**。
- **Codex / Cursor / Gemini 等**：按根 `AGENTS.md` 索引**显式去读**对应 `SKILL.md`。

## 目录

| Skill | 用途 |
|---|---|
| [`payment-system-design`](skills/payment-system-design/) | 设计 / 审计 支付·订阅·计费·权益 系统：有效期、额度、升降级折算、**风控(防套利)**、幂等与并发、可测性预留 |

## 什么是 skill

一个目录，含 `SKILL.md`（带 YAML frontmatter 的 `name` + `description`）+ 可选 `references/` 伴随文件。`description` 决定 Claude Code **何时自动触发**；正文是给 agent 的方法论 / 领域知识。重内容放 `references/`，靠**渐进披露**按需加载，保持 `SKILL.md` 精简。

## 安装 / 使用

**Claude Code**（自动触发）：

```bash
# 用户级（跨项目复用，推荐）
cp -r skills/payment-system-design ~/.claude/skills/
# 或项目级
cp -r skills/payment-system-design <your-project>/.claude/skills/
```

**其它 agent（Codex / Cursor / Gemini…）**：它们不认 Claude 的 `SKILL.md` 自动发现，但认 `AGENTS.md`。两种接法：

- 把本仓库（或某个 skill 目录）vendoring 进你的项目，根 `AGENTS.md` 会指引 agent 在相关任务时去读对应 `SKILL.md`；
- 或在你项目自己的 `AGENTS.md` 里加一行指针，例如：「做支付 / 计费相关任务，先读 `skills/payment-system-design/SKILL.md`」。

> 行为差异：Claude skill 是「按 description 渐进触发」（相关才加载）；`AGENTS.md` 通常「该项目常驻上下文」。所以 `AGENTS.md` 里放**指针**而非整篇，避免每次会话被大段方法论塞满。

## 往里加新 skill 的约定

1. 新建 `skills/<skill-name>/SKILL.md`，frontmatter 必含 `name` + `description`（写清「何时用」，含中英关键词以利触发）。
2. 重内容放 `references/*.md`，`SKILL.md` 指向它们。
3. 一个 skill 一个目录；命名 kebab-case。
4. 同目录加一份薄 `AGENTS.md` 指针（给非 Claude agent）；更新根 `AGENTS.md` 与本 README 目录表。

## 来源

`payment-system-design` 抽象自一次真实的「套餐有效期 / 权益校验 / 微信支付 / 风控」设计会话——先审计现存实现的失效模式，对标 Stripe / Lago / OpenMeter / RevenueCat / 微信支付，再定原则与风控规则。
