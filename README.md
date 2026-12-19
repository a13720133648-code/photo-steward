# 拾图 · AI 视觉管家

选择 JPG、PNG 或 WebP 图片（最大 8 MB），点击分析后，服务端将原图发送至 AI Builders 的 gemini-3.8-flash，返回类别、文字摘要、标签和建议文件名。请避免提交敏感图片。

## 本地运行

复制 .env.example 为 .env，填写 AI_BUILDER_TOKEN。在项目目录执行以下命令，访问 http://127.0.0.1:8765/ 。

```sh
uv run --no-project --python 3.12 --env-file .env app.py
```

## AI Builders 部署

平台从公开仓库根目录构建 Dockerfile，自动注入 AI_BUILDER_TOKEN。不要在部署参数中提交密钥。仅依赖 Python 标准库。

容器启用 CLOUD=1，监听平台 PORT（默认 8000），由平台提供 HTTPS。健康检查路径为 /health。公开分析无需登录，会消耗部署者额度。每个进程滚动一小时最多发起 30 次分析，重启后重新计数。

Git 和 Docker 分别使用白名单。新增源码文件时请同步检查规则。
