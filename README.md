# Obsidian + Cursor Workflow Starter

> 按小红书笔记拆分的 workflow 组件包。你可以整包参考，也可以只取某一篇对应的文件夹。

## 怎么看这个仓库

```text
notes/
  02-researchtrack-workbench/   # 第 2 篇：ResearchTrack + 工作台汇总
  03-assistant-capture/         # 后续篇：小助理 / 碎片捕获（可选）
shared/
  AGENTS.md                     # 可合并到 vault 根的通用 AI 边界
```

每个 `notes/xx-.../` 文件夹都尽量自成一组：说明、示例、可复制 prompt、需要合并的文件。读者如果只想用其中一部分，可以只看对应文件夹。

## 当前推荐入口

第 2 篇对应：

[notes/02-researchtrack-workbench/](notes/02-researchtrack-workbench/)

这一部分讲的是多项目 workflow 的骨架：

```text
项目资料留在项目内
每个项目有自己的 ResearchTrack
每条线抽出 1 个当前下一节点
工作台汇总当前推进视图
本周推进再拆成可执行任务
```

## 小助理放在哪里

小助理、手机 drop、自动合并 hooks 会放在：

[notes/03-assistant-capture/](notes/03-assistant-capture/)

它是后续的捕获模块，不是第 2 篇的主系统。你可以先只搭 `ResearchTrack + 工作台`，等项目系统跑起来后再启用捕获。

## 使用方式

1. 选择你想用的笔记模块文件夹。
2. 阅读该文件夹里的 `README.md`。
3. 把对应示例或文件复制到自己的 vault。
4. 在 Cursor / Codex 中使用该模块给出的 prompt，让 AI 结合你的 vault 迁移。

## 本包不含

- 我的个人项目笔记、真实审稿 active 页、简历材料
- 邮件 IMAP 凭证、剪藏 Cookie、远程 SSH 私钥
- 原始数据、真实路径、真实合作者信息

## License

MIT — 见 [LICENSE](./LICENSE)
