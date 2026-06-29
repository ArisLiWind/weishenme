# 为什么

“为什么”是一个 PC 端答案之书原型。用户在中间填写问题，滑动选择三种问题类型，点击确认后卡片翻转成对应的科学分析结构。

## 功能

- 底部栏完整可用：左侧通知、中间提问、右侧用户。
- 三种提问类型：`为什么……？`、`如果……呢？`、`怎么做……？`。
- 问题中的空格由输入框填写，支持回车或确认按钮触发分析。
- 卡片翻转后展示不同分析方式：
  - 为什么：原因线程和验证方法。
  - 如果呢：A/B 左右对比，文本可直接修改。
  - 怎么做：关键要素拆解。

## 本地运行

这是静态项目，可以直接打开 `index.html`，也可以启动本地服务：

```bash
python3 -m http.server 3031
```

然后访问 `http://127.0.0.1:3031`。

## iOS App

SwiftUI 版本位于 `ios/WeishenmeApp.xcodeproj`，使用 Xcode 打开后选择 iPhone 模拟器运行。

```bash
xcodebuild -project ios/WeishenmeApp.xcodeproj -scheme WeishenmeApp -destination 'generic/platform=iOS Simulator' build
```
