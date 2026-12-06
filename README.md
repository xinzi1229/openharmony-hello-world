# OpenHarmony Hello World (GitHub Actions CI)

这是一个开箱即用的极简 OpenHarmony (Stage 模式) Hello World 工程骨架。
无需在本地安装 DevEco Studio，直接推送到 GitHub 即可通过 GitHub Actions 云端构建出 `.hap` 安装包。

## 目录结构
```text
.
├── .github/workflows/build.yml     # Actions 自动编译工作流配置
├── AppScope/                       # 全局应用元信息
├── entry/                          # 主入口模块 (包含页面与 Ability)
├── build-profile.json5             # 工程编译配置
├── hvigorfile.ts                   # Hvigor 构建脚本
└── oh-package.json5                # 包管理配置
```

## 使用方法
1. 解压本压缩包并进入目录：
   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   ```
2. 在 GitHub 上新建一个仓库（公开或私有均可），关联并推送到远程：
   ```bash
   git remote add origin <你的GitHub仓库地址>
   git branch -M main
   git push -u origin main
   ```
3. 打开 GitHub 仓库页面的 **Actions** 标签页，工作流会自动运行。
4. 构建完成后，在 **Artifacts** 区域即可直接下载编译生成的 `openharmony-hello-world-hap`。
