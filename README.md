# 网页打包 IPA

把网页打包成 iPhone 应用，打开就像 App 一样，不用在 Safari 里找。

## 下载

点下面链接直接下载 IPA 文件：

- [蓝奏优享](https://github.com/h9fd69bvbx-cell/lulu-dawang-source/releases/download/lanzou-v1-8/LanzouWrapper.ipa)（打开 https://www.ilanzou.com）
- [蓝奏云](https://github.com/h9fd69bvbx-cell/lulu-dawang-source/releases/download/lanzou-v1-8/LanzouCloud.ipa)（打开 https://www.lanzou.com）
- [GitHub](https://github.com/h9fd69bvbx-cell/lulu-dawang-source/releases/download/lanzou-v1-8/GitHubWrapper.ipa)（打开 https://github.com）

## 怎么安装

1. 下载上面的 IPA 文件。
2. 用 LCSign 等签名工具签名安装。
3. 签名时不要用证书的包名，用文件自己的包名，不然会顶掉桌面上已有的应用。

## 说明

- 这三个都是未签名 IPA，签名后才能装到手机上。
- 里面就是一个全屏网页，登录状态会保留，支持左滑返回。
- 源码在这个仓库的 `lanzou-build` 分支，推送后会自动编译并发布到 Releases。
