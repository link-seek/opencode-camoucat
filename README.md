# opencode-camoucat

独立测试仓：**官方 Camoucat（原 Camoufox）MCP** + 给 agent 的 skill，挂到独立 opencode 实例。

- 驱动走官方 MCP：`camoucat mcp`（npm 包 `camoucat@0.5.12` / camoucore，Node ≥22.15）
- 镜像基于 `opencode-tools`，Python venv 只用于 `camoucat fetch` 固定浏览器构建；npm launcher 通过
  `CAMOUCAT_EXECUTABLE_PATH` 复用同一份浏览器，不重复下载
- skill：`skills/boss-login/SKILL.md`（BOSS直聘 扫码登录：求职端 / 招聘端、取二维码、等扫码）
- 登录态是 session 级的（官方 MCP 不回写 profile）；需要跨重启复用要另做持久 profile
- 用完即删：删掉部署 + 本仓 + SWR 镜像即可

## 构建

`link-seek/url2hc` → `build-to-swr.yml`，dockerfile 用本仓 `Dockerfile`（或 inline 版本），
target_name=`opencode-camoucat`。
