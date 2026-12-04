# GuessPicture

图片缩放交互学习示例。

## 功能与定位

演示点击图片放大、显示遮罩和再次点击还原。仓库含 questions.plist，但当前 ViewController 没有接入完整猜题、判题或计分流程。

## 获取与运行

```sh
git clone https://github.com/wcxdell/GuessPicture.git
cd GuessPicture
open GuessPicture.xcodeproj
```

需要 macOS、Xcode 和 iOS UIKit 环境。带演示工程的仓库可选择模拟器运行；真机需要配置自己的签名团队。工程保留历史 SDK 设置，现代 Xcode 可能要求调整部署版本、签名和第三方依赖。仓库未发布可直接承诺兼容的 Swift Package 或 CocoaPods 安装版本。

## 接入示例

打开示例后点击图片放大，再次点击图片或遮罩恢复。需要保留 Storyboard 中 imageButton 与 zoomAction 的连接。

集成思路：显式 zoomed 状态决定是否放大；使用视图 transform 实现动画；还原时恢复 identity，避免写死初始坐标。

## 代码结构

ViewController 管理缩放状态和用户操作；coverButton 提供可点击遮罩；Storyboard 管理原始布局；questions.plist 为历史题目资源。新增题目逻辑时建议独立建立题目模型和进度管理对象。

## 本轮维护

用显式状态替代通过透明度推断状态；移除写死的缩小尺寸与位置；按可用区域等比缩放；动画从当前状态继续，允许再次交互；遮罩随容器尺寸调整。

## 使用边界

尚不是完整游戏。缩放期间旋转或改变容器大小没有专门过渡处理。仍需宿主提供无障碍说明和完整设备适配。

UIKit 操作应在主线程执行。本轮按维护要求没有运行测试、构建或运行验证，因此未声明对当前 Xcode/iOS 的兼容性验收结果。

## 贡献与授权

欢迎通过 Issue 提交操作步骤、系统版本、期望与实际表现，通过 Pull Request 提交改进。请保留源文件及第三方组件的原有版权声明。公开仓库不自动授予任意使用授权；对外分发或商用前应确认仓库和依赖的适用许可证。
