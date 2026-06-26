# AGENTS.md

本仓库是可复用的 **agent 设计 skill 合集**，工具无关。任何 agent（Codex / Cursor / Claude Code / Gemini 等）在相关任务时应**先读对应 skill 再动手**，别重复造轮子。

## 何时读哪个 skill

| 任务涉及 | 读 |
|---|---|
| 支付 / 订阅 / 计费 / 套餐有效期 / 额度 / 折算 / 退款 / 风控 / 权益校验 | `skills/payment-system-design/SKILL.md`（+ 其 `references/`） |

## 约定

- 每个 skill = `skills/<name>/SKILL.md`（带 `name` / `description` frontmatter）+ 可选 `references/*.md` + 一份薄 `AGENTS.md` 指针。
- `SKILL.md` 是唯一真相源。Claude Code 按 `description` 自动触发；其它 agent 按上表显式去读。
- 重内容在 `references/`，**按需读取**，别一次性全塞进上下文。
