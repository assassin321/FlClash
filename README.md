<div align="center">

<h1>
  <img src="./assets/images/icon.png" alt="FlClash" width="128" />
</h1>

<h1>FlClash</h1>

<p><strong>Another Mihomo Client</strong> — 轻量高效的跨平台 Mihomo 客户端</p>

<p>
  <a href="https://github.com/assassin321/FlClash/releases/latest"><img src="https://img.shields.io/github/v/release/assassin321/FlClash?style=flat-square&label=Release&labelColor=1f2328&color=238636" alt="Latest Release" /></a>
  <a href="https://github.com/MetaCubeX/mihomo/releases/latest"><img src="https://img.shields.io/github/v/release/MetaCubeX/mihomo?style=flat-square&label=Mihomo&labelColor=1f2328&color=6e40c9" alt="Mihomo Core" /></a>
</p>

<p>
  <a href="#安装与下载">安装与下载</a> &nbsp;·&nbsp;
  <a href="#常见问题">常见问题</a> &nbsp;·&nbsp;
  <a href="#开发者指南">开发者指南</a> &nbsp;·&nbsp;
  <a href="#致谢">致谢</a>
</p>

<p>
  <sub>
    <strong>简体中文</strong> &nbsp;/&nbsp;
    <a href="readme/README_en.md">English</a> &nbsp;/&nbsp;
    <a href="readme/README_ru.md">Русский</a> &nbsp;/&nbsp;
    <a href="readme/README_fa.md">فارسی</a> &nbsp;/&nbsp;
    <a href="readme/README_ja.md">日本語</a> &nbsp;/&nbsp;
    <a href="readme/README_ko.md">한국어</a>
  </sub>
</p>

</div>

<br />

## 安装与下载

前往 **[GitHub Releases](https://github.com/assassin321/FlClash/releases/latest)** 下载对应平台的最新安装包：

| 平台 | 最低系统要求 | 支持架构 / 版本 | 说明 |
| :--- | :--- | :--- | :--- |
| **Windows** | Windows 8.1+ | `x64` / `arm64` | 安装包内置权限处理 |
| **Android** | Android 7.0+ | `ARMv8` / `ARMv7` / `x86_64` / `Universal` | 现代设备优先选择 `ARMv8` |
| **Android TV** | Android 7.0+ | `ARMv8` / `ARMv7` (32 位) | 完整大屏遥控适配 |

<br />

## 常见问题

<details>
<summary><strong>旧硬件兼容版本与 Android 运行环境说明</strong></summary>
<br />

- **Android**：系统需满足 Android 7.0+，请检查是否已授予充足的后台运行权限，避免被系统后台策略回收
- **桌面端旧硬件**：若设备 CPU 较旧或不支持较新指令集，请按架构选择对应的 `Compatible` 兼容版本
- **安全与隐私**：FlClash 全流程开源透明，CI/CD 自动构建并由 SignPath 开源基金会审核签名，不收集任何用户数据

</details>

<details>
<summary><strong>桌面端权限与 TUN 虚拟网卡授权</strong></summary>
<br />

- **Windows**：安装包已内置管理员权限处理，日常使用无需反复手动授权
- **macOS / Linux**：开启 TUN 虚拟网卡时，请在系统弹窗中输入正确的系统密码以完成授权
- **排障建议**：如遇异常报错，请先确认后台无其他代理软件占用冲突端口，并在提交反馈时附带 Debug 日志

</details>

<details>
<summary><strong>macOS 首次安装提示无法打开怎么办？</strong></summary>
<br />

根据芯片架构（Intel / Apple Silicon）下载 `.dmg` 安装包，将 FlClash 拖入 `应用程序 (Applications)` 文件夹

由于[当前暂未购买 Apple 商业开发者证书](https://support.apple.com/en-us/102445)，首次启动请按以下任一方式解除系统拦截：

1. **推荐**：在「访达 → 应用程序」中**右键点击 FlClash → 打开**，在系统确认弹窗中再次点击「打开」
2. **备选**：若已被阻止，前往「系统设置 → 隐私与安全性」，找到 FlClash 并点击「仍要打开」

首次开启 TUN 模式时，按系统提示输入密码允许创建虚拟网络接口即可

</details>

<details>
<summary><strong>订阅导入失败或节点异常如何排查？</strong></summary>
<br />

- 若导入失败，请优先在服务商后台重置订阅链接后重新尝试
- 若持续异常，请先向节点服务商核对配置格式；确认属于客户端问题后，欢迎随时提交高质量 Issue

</details>

<br />

## 开发者指南

<details>
<summary><strong>从源码构建（以 Windows 为例）</strong></summary>
<br />

- **系统要求**：Windows 10 及以上
- **依赖环境**：`Git`、`Visual Studio`、`Flutter 3.47.x`、`Golang`、`Inno Setup`、`Rust`

```bash
# 获取依赖
flutter pub get

# 仅构建 Core 内核
dart .\setup.dart windows --arch amd64 --out core

# 构建应用（追加 --compatible 可生成兼容版）
dart .\setup.dart windows --arch amd64 --out app --compatible
```

构建完成后，最终产物位于 `dist/` 目录

</details>

<a id="script-ui"></a>
<details>
<summary><strong>自定义覆写脚本 UI 适配</strong></summary>
<br />

FlClash 支持外置 JavaScript 覆写脚本与内置图形化开关联动。以 AIsouler 的 [MyClash 脚本/配置分享](https://github.com/AIsouler/MyClash) 为例，在脚本首行添加以下声明即可启用：

```js
const Compatible_With_FlClash = { ruleOptionsEnable: true };
```

若开关同时包含策略组与其他功能开关，可通过 `policyGroupOptions` 声明策略组开关名称；未声明的开关将自动归纳至「其他设置」二级菜单（未声明 `policyGroupOptions` 或名称不匹配时，所有开关将平铺展示）：

```js
const Compatible_With_FlClash = {
  ruleOptionsEnable: true,
  // 声明属于策略组的开关名称，需与 ruleOptionsEnable 中的键完全一致
  policyGroupOptions: ['🚀 节点选择', '🛑 广告拦截'],
};
```

</details>

## 致谢

- **[Bettbox](https://github.com/appshubcc/Bettbox)**：轻量高效的跨平台 Mihomo客户端
- **[FlClash](https://github.com/chen08209/FlClash)**：项目起源于优秀的开源项目 FlClash，向原作者的开创性探索与贡献致敬
- **[Mihomo](https://github.com/MetaCubeX/mihomo)**：强大灵活的核心驱动
- **[Contributors](https://github.com/assassin321/FlClash/graphs/contributors)**：感谢所有为 FlClash 贡献代码、反馈问题与参与社区建设的兄弟们

同时感谢以下开源项目的启发与参考：[Zashboard](https://github.com/Zephyruso/zashboard)、[CMFA](https://github.com/MetaCubeX/ClashMetaForAndroid)、[Sparkle](https://github.com/xishang0128/sparkle)、[SFA](https://github.com/SagerNet/sing-box-for-android)、[HUSI](https://github.com/xchacha20-poly1305/husi)、[V2rayN](https://github.com/2dust/v2rayN)、[Bett-rules](https://github.com/appshubcc/bett-rules)

<br />

## 开源协议

本项目采用 [GPL-3.0 License](LICENSE) 开源协议
