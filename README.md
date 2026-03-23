# excel-paper-figure-coach（精简版）

这个仓库只发布一个 Skill：`excel-paper-figure-coach`。

## 依赖说明

本 Skill **依赖你朋友本机已安装** `citation-assistant`。

也就是说：
- 你这个仓库不再打包 `citation-assistant`
- 朋友必须先能正常调用自己的 `citation-assistant`

## 本仓库包含

```text
excel-paper-figure-coach/
├─ SKILL.md
└─ templates/
   ├─ r_figure_templates.R
   └─ top_journal_style_library.md
```

## 一键安装（朋友直接复制运行）

先把下面命令里的 `YOUR_REPO_URL` 改成你的仓库地址。

### Windows PowerShell

```powershell
$repo = "[YOUR_REPO_URL](https://github.com/yezhuaisen/-.git)"
$tmp = Join-Path $env:TEMP "excel-paper-figure-coach"
if (Test-Path $tmp) { Remove-Item $tmp -Recurse -Force }
git clone $repo $tmp
New-Item -ItemType Directory -Force -Path "$HOME\.claude\skills" | Out-Null
Copy-Item "$tmp\excel-paper-figure-coach" "$HOME\.claude\skills\" -Recurse -Force
Write-Host "Installed: $HOME\.claude\skills\excel-paper-figure-coach"
```

### macOS / Linux

```bash
REPO_URL="[YOUR_REPO_URL](https://github.com/yezhuaisen/-.git)"
TMP_DIR="/tmp/excel-paper-figure-coach"
rm -rf "$TMP_DIR"
git clone "$REPO_URL" "$TMP_DIR"
mkdir -p ~/.claude/skills
cp -R "$TMP_DIR/excel-paper-figure-coach" ~/.claude/skills/
echo "Installed: ~/.claude/skills/excel-paper-figure-coach"
```

## 安装后检查

请确认以下文件存在：

- `~/.claude/skills/excel-paper-figure-coach/SKILL.md`
- `~/.claude/skills/excel-paper-figure-coach/templates/r_figure_templates.R`
- `~/.claude/skills/excel-paper-figure-coach/templates/top_journal_style_library.md`

然后重开 VS Code Chat 会话（或重启 VS Code）。

## 使用示例

在聊天里输入：

- “这是我的 Excel 路径，主题是 XXX，横轴 A，纵轴 B，分组 C，请先检索文献再给我 R 代码。”

## 默认行为

- 每次先调用 `citation-assistant` 做文献检索
- 与本地模板融合后生成 R 绘图代码
- 默认导出 `600 dpi`
- 默认保存到数据文件同目录

## 常见问题

### Q1：为什么报 citation 相关错误？

A：通常是因为你朋友本机 `citation-assistant` 未安装或未正确配置。

### Q2：需要提交 API Key 吗？

A：不需要。不要把 `.env` 或任何密钥提交到仓库。
