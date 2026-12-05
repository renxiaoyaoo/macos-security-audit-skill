# macOS Maintenance Skills

两份可独立使用的 macOS Agent Skill。它们采用通用的 `SKILL.md` 格式，无需特定 Agent、插件、API Key 或额外依赖。

| Skill | 用途 | 示例 |
| --- | --- | --- |
| [macos-security-audit-skill](skills/macos-security-audit-skill/SKILL.md) | 检查登录项、后台服务、定时任务和隐私授权，并按授权撤销或移除指定条目 | 检查这台 Mac 的自启动和高权限 App，列出发现 |
| [macos-disk-cleanup-skill](skills/macos-disk-cleanup-skill/SKILL.md) | 定位磁盘占用，核实可重建数据，执行已授权的清理并复测空间 | 磁盘只剩 5 GB，找出可以安全清理的项目 |

把所需 Skill 的整个目录放入你所用 Agent 的 Skill 搜索路径。对于支持读取本地文件但不支持自动发现 Skill 的 Agent，可以直接给它对应的 `SKILL.md` 路径。审计目标是 macOS。支持远程执行的 Agent 应先确认命令和图形界面对应同一台 Mac、同一用户。

两份 Skill 都可以只读运行。执行修改时，以用户指定的目标和动作、所用 Agent 的权限以及 macOS 的认证要求为准。

许可证：[BSD Zero Clause (0BSD)](LICENSE)。
