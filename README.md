# Obsidian + Cursor 工作流 Starter

> 从个人 vault 导出的**可 fork 片段**：让 Cursor / Codex 在你说「先记着」时**只捕获、不擅自执行**。

配套小红书系列：《我把科研、临床、带娃碎片，收进一套工作流了》· 第 2 篇主题。

## 这是什么

不是完整 Obsidian 库，而是一套可以**合并进你自己的 vault** 的：

- `AGENTS.md` — AI 全局边界（捕获 vs 整理 vs 需确认才写入）
- `.cursor/rules/` — 「小助理」触发词与禁止项
- `.cursor/hooks.json` — 打开工程时自动合并手机 drop
- `0 工作流/` — 定稿 workflow 文档 + 空收件箱 + 合并脚本

核心口令：

```text
小助理：下周问排班；idea：某假设；通知：附件还没下完
```

→ 只追加到 `0 工作流/小助理收件箱.md`，回复「已记入，未执行」。

另开意图再说 `小助理整理`，才讨论迁往项目 track / 工作台。

## 快速开始

1. **Fork / Clone** 本仓库。
2. 用 Cursor **打开仓库根目录**（或把 `.cursor/`、`AGENTS.md`、`0 工作流/` 复制进已有 vault 后打开 vault 根）。
3. 读 [SETUP.md](./SETUP.md) 完成 Obsidian 库路径与（可选）手机 WebDAV。
4. 在 Agent 模式试一句：`小助理：测试捕获一条`

详细步骤、目录说明、手机快捷指令 → **[SETUP.md](./SETUP.md)**  
架构背景 → **`0 工作流/workflows/3.0 …`** · 捕获定稿 → **`0 工作流/workflows/3.6 …`**

## 设计原则（五条里的前两条）

1. **捕获与执行分开** — 碎片先进收件箱，不自动改工作台、项目页。
2. **整理要确认** — AI 列建议，你点头后再写入。

## 本包不含

- 个人项目笔记、简历、审稿 active 页
- 邮件 IMAP 凭证、剪藏 Cookie、远程 SSH 私钥
- 完整 `workflows/` 3.1～3.8（会按系列篇目逐步追加 release）

## License

MIT — 见 [LICENSE](./LICENSE)
