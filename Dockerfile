# 1. 基础镜像：选择最适合当前技术栈的轻量级官方镜像
FROM golang:1.18-alpine

# 2. 工作目录：必须全局设定为 /app
WORKDIR /app

# 3. 系统依赖：安装编译和运行所需的系统级依赖，并清理缓存
RUN apk add --no-cache git make gcc musl-dev

# 4. 依赖安装：缓存 Go module
COPY go.mod go.sum ./
RUN go mod download

# 5. 代码拷贝：将当前目录下的所有文件拷贝到容器的 /app 目录下
COPY . /app

# 6. 构建应用
RUN go build -o wppapi cmd/whatsapp_server.go

# 7. 网络与端口：暴露 3000 端口
EXPOSE 3000

# 8. 启动命令：确保容器一启动就能跑起核心服务，并且绑定到 0.0.0.0
CMD ["/app/wppapi", "-mode=run"]