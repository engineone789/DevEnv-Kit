# DevEnv Kit · Linux 开发环境部署工具箱

原创作者：小傅哥
<br/>博客：[https://bugstack.cn](https://bugstack.cn)

在小傅哥的基础之上改的属于自己的版本

## 一、一键部署脚本

这里为你准备一键安装 Docker 环境的脚本文件，你可以非常省心的完成 Docker 部署。使用方式如下。


- **地址**：<https://github.com/fuzhengwei/xfg-dev-tech-docker-install>
- **地址**：<https://gitcode.com/Yao__Shun__Yu/xfg-dev-tech-docker-install>

本文档介绍如何执行项目中的各个脚本，包括权限设置和执行步骤。操作视频：[https://www.bilibili.com/video/BV1oaNazEEf5](https://www.bilibili.com/video/BV1oaNazEEf5)

📢 如果执行过程中没有权限，可以在命令前加一个 `sudo` 如 `sudo yum install git`

### 1. 安装Git

**Centos**

```java
# sudo yum install git
```

**Ubuntu**

```java
# sudo apt update
# sudo apt install nodejs npm
# node -v
# npm -v
# apt-get install git
```

### 2. 下载安装脚本（github\gitcode）

**注意**

```java
cd /
mkdir dev-ops
cd dev-ops
```

之后在执行 git clone 操作，不要在 ~ 目录下，会有 root 权限。

```java
$ git clone https://gitcode.com/Yao__Shun__Yu/xfg-dev-tech-docker-install.git
$ git clone https://github.com/fuzhengwei/xfg-dev-tech-docker-install.git
```
### 3. 为所有脚本添加可执行权限

```java
$ find . -name "*.sh" -type f -exec chmod +x {} \;
```

### 4. 安装 Docker (会自动选择对应系统)

```java
$ sudo ./run_install_docker.sh # 支持 Ubuntu/CentOS
```

docker 常用命令；

- docker --version          # 查看Docker版本
- docker ps                 # 查看运行中的容器
- docker images             # 查看本地镜像
- docker pull hello-world   # 拉取测试镜像
- docker run hello-world    # 运行测试容器
- docker rm nginx           # 删除服务
- docker rmi nginx          # 删除镜像
- docker exec -it nginx /bin/bash # 进入服务

### 5. 安装开发软件 (MySQL, Redis, Nacos 等)

```java
$ sudo ./run_install_software.sh
```

在 Docker Hub 软件菜单选择 `nginx`，安装后访问 `http://服务器IP:9000`。主配置为 `software/nginx/conf/nginx.conf`，站点文件位于 `software/nginx/html/`。

安装 TDengine 时，可在 `software/tdengine/.root-password` 中保存一行预设的 root 密码，并将文件权限设为 `600`。安装脚本会读取该密码，设置 root 账户并验证登录。新检出的工作区也可以在安装时交互输入密码。

### 6. 安装 JDK (可选，支持 8/17) - 查看帮助文档，Ubuntu 使用 apt 命令安装

```java
$ sudo ./environment/jdk/install-java.sh -v 8
```

### 7. 安装 Maven - 查看帮助文档，Ubuntu 使用 apt 命令安装

```java
$ sudo ./environment/maven/install-maven.sh
```

### 8. 安装 Terminal AI 工具(安装时候，推荐使用 opencode)

```java
sudo ./terminal.sh
```

- https://github.com/sst/opencode
- https://github.com/BurntSushi/ripgrep/releases/

>terminal.sh 脚本安装，已将 opencode、ripgrep 所需内容做好了镜像。让你可以便捷安装。

### 9. openclaw 大龙虾

```java
sudo ./openclaw.sh
sudo ./openclaw-cn.sh
```

---

关于如何使用 Docker 部署项目教程；[https://bugstack.cn/md/road-map/docker-deploy-project.html](https://bugstack.cn/md/road-map/docker-deploy-project.html)
