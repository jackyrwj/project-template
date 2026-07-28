#!/usr/bin/env bash
# 发版前的准备脚本，由 semantic-release 的 @semantic-release/exec 调用。
# 参数 $1 是即将发布的版本号（如 1.2.3）。
#
# TODO: 根据项目需要修改，例如：
#   - 写入版本号到 manifest.json / package.json / pyproject.toml
#   - 打包构建产物（zip、wheel 等）
#
# 如果项目不需要额外准备，可以删除此文件。

set -euo pipefail

VERSION="$1"
echo "Preparing release v${VERSION}"

# 示例：写入版本号到 package.json（取消注释使用）
# node -e "
#   const fs = require('fs');
#   const pkg = JSON.parse(fs.readFileSync('package.json', 'utf8'));
#   pkg.version = '${VERSION}';
#   fs.writeFileSync('package.json', JSON.stringify(pkg, null, 2) + '\n');
# "
