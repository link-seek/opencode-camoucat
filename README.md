# opencode-camoucat

独立测试仓：**官方 Camoucat（原 Camoufox）** + 给 agent 的 skill，挂到独立 opencode 实例。

- 不写 MCP、不写自定义浏览器服务；agent 用 bash 跑官方 Python API 驱动 Camoucat
- 镜像基于 `opencode-tools`（同一套 OpenCode 运行时），额外装 `camoucat[geoip]`（venv `/opt/camoucat-venv`）
- skill：`skills/boss-login/SKILL.md`（BOSS直聘 扫码登录：求职端 / 招聘端、取二维码原图、防占位/过期）
- 用完即删：删掉部署 + 本仓 + SWR 镜像即可

## 构建

`link-seek/url2hc` → `build-to-swr.yml`，dockerfile 用本仓 `Dockerfile`（或 inline 版本），
target_name=`opencode-camoucat`。
