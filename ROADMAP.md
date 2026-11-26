# 项目进度

## 当前阶段

维护 Docker 中间件的交互式安装流程。TDengine 和 NGINX 已通过本地检查，容器验收待完成。

## 已完成

- 在 Docker Hub 安装菜单接入 TDengine 3.2.3.0，并将数据和日志持久化到 `software/tdengine/` 下。
- TDengine 首次安装仅设置 root 密码并验证登录。可通过本地 `.root-password` 预设密码，或在安装时交互输入。
- 在 Docker Hub 安装菜单接入 NGINX 1.24.0，映射 `9000:80`，复用 `software/nginx/conf/nginx.conf` 并提供首页和 50x 错误页。

## 待办与阻塞

- 当前环境缺少 Docker。待在 Linux Docker 环境验证镜像拉取、容器启动、root 改密和重启后的持久化。
- 待在 Linux Docker 环境验证 NGINX 镜像启动、挂载和宿主机 `9000` 访问。

## 最近验证

- 2026-11-26 通过 Shell 语法检查、两份 Compose 的 YAML 解析和 16 个安装流程模拟场景，覆盖 NGINX 单独安装、跳过已有实例和与 TDengine 同装。
- 2026-11-26 核对 NGINX 新配置路径对应的 Compose 挂载，用本机 NGINX 1.24.0 复验语法，临时 Unix socket 对 `/` 和 `/50x.html` 均返回 HTTP 200。
