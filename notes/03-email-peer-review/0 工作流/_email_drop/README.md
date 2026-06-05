# _email_drop

QQ 邮件**待整理**原文（暂存区，不是仓库）。Phase 1 手动粘贴；Phase 2 由 `Fetch-QQEmail.ps1` 写入。  
整理意图 `邮件整理` 时由 Cursor 解析。

主文档：[[0 工作流/workflows/3.7 Workflow ：QQ 邮件筛选入库]]

## 核心规则

**整理确认后 → 直接删除 drop 文件。** 摘要与待办已写入 `10/` `11/` `12/` 或 [[小助理收件箱]]，不必保留原文，**不要用 `_done/` 囤积**。

## 目录约定

| 路径 | 用途 |
|------|------|
| 本目录根 | 待整理的 `.md`（排除 README、模板） |
| `_imported_message_ids.txt` | 已入库邮件 ID（防 IMAP 重复拉取） |
| `_failed/` | 格式错误 + 同名 `.log` |

## 单条 drop 文件格式

文件名：`yyyyMMdd-HHmmss-主题简写.md`

```markdown
---
from: "editorial@journal.com"
subject: "Review invitation ..."
received_at: 2026-05-25T14:30+08:00
source: qq-paste
attachments: "manuscript.pdf; cover_letter.pdf"
---

（QQ 邮件正文全文）
```

## 与队列页

`Merge-EmailDrop.ps1` 扫描本目录，刷新 [[0 工作流/邮件待整理队列]]（不解析正文）。

## 手动刷新队列

```powershell
cd "<YOUR_VAULT>\0 工作流\scripts"
.\Merge-EmailDrop.ps1
```

## 去重

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\Register-EmailDrops.ps1
```

## 模板

复制 [[0 工作流/_email_drop/_email-drop.template]] 新建文件。
