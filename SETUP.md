# 安装与合并

## 方式 A · 当作新库骨架

1. Clone 本仓库到本地文件夹。
2. Obsidian → **打开文件夹作为库**。
3. Cursor → **Open Folder** 选同一文件夹。
4. 确认 `.cursor/hooks.json` 存在；重启 Cursor 后 Hooks 输出应见 `Merge-AssistantDrop`（无 drop 时为 merged=0）。

## 方式 B · 合并进已有 vault

复制以下内容到你的 vault 根（已存在则合并，勿覆盖个人收件箱内容）：

| 来源 | 目标 |
|------|------|
| `AGENTS.md` | vault 根（可手工合并章节） |
| `.cursor/rules/assistant-inbox.mdc` | `.cursor/rules/` |
| `.cursor/hooks/` + `hooks.json` | `.cursor/` |
| `0 工作流/workflows/3.0*.md` `3.6*.md` | `0 工作流/workflows/` |
| `0 工作流/scripts/Merge-AssistantDrop.ps1` | `0 工作流/scripts/` |
| `0 工作流/_assistant_drop/` | 整目录 |
| `0 工作流/小助理收件箱.md` | 仅当还没有收件箱时使用模板 |

合并后 Cursor 打开 **vault 根目录**（不是子文件夹）。

## 验证捕获

Agent 模式发送：

```text
小助理：安装验证条目
```

预期：

- `0 工作流/小助理收件箱.md` 的 `## 杂项`（或对应区）多一行 `- [ ] …`
- AI 回复仅列新增条目 +「已记入收件箱，未执行」
- **不会**改工作台、不会展开方案

## 验证整理

```text
小助理整理
```

预期：列出 open 项，询问迁往何处；**未经你确认不写入其他页**。

## 手机捕获（可选）

见 `0 工作流/workflows/3.6 …` §二：

1. iOS 快捷指令生成 drop 文件（frontmatter + 正文）。
2. WebDAV PUT 到 `<云同步目录>/<vault名>/0 工作流/_assistant_drop/`。
3. PC 打开 Cursor 后 Hook 自动合并。

云同步文件夹名、WebDAV 路径因人而异；workflow 文档里用 `<VAULT_SYNC_FOLDER>` 占位，请替换成你的坚果云 / Synology 路径。

## 手动合并 drop

Hook 未触发时：

```powershell
cd "<YOUR_VAULT>/0 工作流/scripts"
.\Merge-AssistantDrop.ps1
```

脚本用相对路径定位收件箱，**无需**改脚本内绝对路径。

## 常见问题

| 现象 | 处理 |
|------|------|
| 说「小助理」仍被展开执行 | 确认 Agent 模式；规则 `assistant-inbox.mdc` 在 `.cursor/rules/`；消息含「整理」会走另一模式 |
| drop 不消失 | 手动跑 `Merge-AssistantDrop.ps1`；查 `_assistant_drop/_failed/*.log` |
| 收件箱缺四个 `##` 区 | 对照模板补全：待办 / 想法 / 通知 / 杂项 |
