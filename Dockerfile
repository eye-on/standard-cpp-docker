FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

# 更新源并安装标准 C++ 开发工具链
RUN apt-get update && apt-get install -y --no-install-recommends \
    # 编译器
    gcc-14 g++-14 \
    # 设为默认编译器
    && update-alternatives --install /usr/bin/gcc gcc /usr/bin/gcc-14 100 \
    && update-alternatives --install /usr/bin/g++ g++ /usr/bin/g++-14 100 \
    && update-alternatives --install /usr/bin/cc  cc  /usr/bin/gcc-14 100 \
    && update-alternatives --install /usr/bin/c++ c++ /usr/bin/g++-14 100 \
    # 构建工具
    && apt-get install -y --no-install-recommends \
    cmake \
    make \
    ninja-build \
    # 调试 & 分析工具
    gdb \
    valgrind \
    strace \
    # 常用开发库
    pkg-config \
    libboost-all-dev \
    libssl-dev \
    libfmt-dev \
    libspdlog-dev \
    libgtest-dev \
    libbenchmark-dev \
    nlohmann-json3-dev \
    # 其他工具
    git \
    vim \
    nano \
    curl \
    wget \
    # 清理缓存
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

ENV DEBIAN_FRONTEND=

# 设置工作目录
WORKDIR /workspace

# 默认以 bash 启动
CMD ["/bin/bash"]
