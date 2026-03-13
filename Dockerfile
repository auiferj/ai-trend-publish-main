FROM denoland/deno:latest

WORKDIR /app

# 1. 复制所有文件
COPY . .

# 2. 【核心】删除本地可能存在的 lock 和 node_modules，让容器重新生成映射
RUN rm -rf node_modules deno.lock

# 3. 强制安装依赖
RUN deno install

# 4. 启动
CMD ["deno", "task", "start"]