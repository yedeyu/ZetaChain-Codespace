#!/bin/bash
set -e

echo "--- Starting Environment Setup ---"

# 1. 安装 Foundry (包含 forge, cast, anvil, chisel)
if ! command -v forge &> /dev/null; then
    echo "Installing Foundry..."
    curl -L https://foundry.paradigm.xyz | bash
    
    # 将 Foundry 添加到当前 PATH (用于脚本后续执行)
    export PATH="$PATH:$HOME/.foundry/bin"
    
    # 运行 foundryup 下载二进制文件
    foundryup
    
    # 将 PATH 永久添加到 bashrc 和 zshrc (确保下次进入终端时可用)
    # 注意：在 javascript-node 镜像中，用户目录通常是 /home/node
    echo 'export PATH="$PATH:$HOME/.foundry/bin"' >> $HOME/.bashrc
    echo 'export PATH="$PATH:$HOME/.foundry/bin"' >> $HOME/.zshrc
    
    echo "Foundry installed successfully."
else
    echo "Foundry is already installed."
fi

# 2. 安装 ZetaChain CLI
echo "Installing ZetaChain CLI..."
# 使用 sudo 以避免全局安装时的权限问题 (Codespace 中 sudo 是免密的)
sudo npm install -g zetachain

echo "--- Setup Complete! ---"
echo "Run 'source ~/.zshrc' if commands are not found immediately."