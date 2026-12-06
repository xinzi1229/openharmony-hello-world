# HarmonyOS Hello World（GitHub Actions 云端构建）

一个极简的 HarmonyOS Stage 模型工程：页面中央有一个按钮，点击后上方显示 **Hello World**。
无需本地安装 DevEco Studio，推送到 GitHub 即可在云端 Docker 容器里编译出 `.hap`。

## 功能

```ets
@Entry
@Component
struct Index {
  @State message: string = '';

  build() {
    Column() {
      Text(this.message)            // 未点击时为空，点击后变为 Hello World
        .fontSize(40)
        .fontWeight(FontWeight.Bold)
        .height(80)

      Button('点击显示 Hello World')
        .onClick(() => { this.message = 'Hello World'; })
    }
    .width('100%').height('100%')
    .justifyContent(FlexAlign.Center)
  }
}
```

## 目录结构

```text
.
├── .github/workflows/build.yml          # 云端构建流水线
├── AppScope/
│   ├── app.json5                        # 包名 / 版本
│   └── resources/base/media/app_icon.png
├── entry/
│   ├── build-profile.json5
│   ├── hvigorfile.ts
│   ├── oh-package.json5
│   └── src/main/
│       ├── ets/entryability/EntryAbility.ets
│       ├── ets/pages/Index.ets          # 按钮 + Hello World 页面
│       ├── module.json5
│       └── resources/
├── hvigor/hvigor-config.json5           # hvigor 版本与构建参数
├── build-profile.json5                  # 工程级构建配置
├── hvigorfile.ts
└── oh-package.json5
```

## 构建环境

| 项目 | 取值 |
|---|---|
| 构建镜像 | `springtwr/harmonyos-clt:26.0.1.450`（内置 hvigorw / ohpm / hdc / hap-sign-tool） |
| hvigor | 6.26.22 |
| ohpm | 26.0.1.220 |
| SDK | HarmonyOS 26.0.1（API 26） |
| Node / JDK | v24 / JDK 21 |

## 流水线

`push` 到 `main` 或手动 `workflow_dispatch` 触发：

1. 在容器内执行 `ohpm install`
2. `hvigorw assembleHap --no-daemon`
3. 上传 Actions Artifact
4. 把 `*.hap` 发布到 `latest` Release（公开直链，无需登录）

产物：`entry/build/default/outputs/default/entry-default-unsigned.hap`

## 关于签名

当前工程 **未配置签名**（`signingConfigs: []`），产出的是 `unsigned` HAP，仅用于验证构建链路是否通畅。
真机安装需要签名，两种方式：

- **DevEco Studio**：打开工程 → `File > Project Structure > Signing Configs` → 勾选 `Automatically generate signature`（需登录华为开发者账号），再运行到设备。
- **命令行**：用 `hap-sign-tool` 配合自己的 `.p12` / `.cer` / `.p7b` 手动签名，证书需与设备 UDID 匹配。

## 迁移说明

原始骨架是 OpenHarmony API 10 的旧结构，直接放到新版工具链上会连续报错，本仓库已做如下迁移：

1. 补 `hvigor/hvigor-config.json5`，`modelVersion` 设为 `26.0.1`
2. `build-profile.json5` 改为新 schema：`compileSdkVersion` 移出 `app`，`products[].compatibleSdkVersion` 用纯版本号字符串 `"26.0.1"`
3. `oh-package.json5`（工程级与模块级）补 `modelVersion`
4. 替换原压缩包里 67 字节的损坏 PNG（`libpng error: IHDR: CRC error`）
5. 构建镜像由不存在的 `ghcr.io/openharmony-sig/ohos-builder:latest` 换成可用的 `springtwr/harmonyos-clt`
