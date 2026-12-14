以命令行的形式快速配置谷歌Platform-Tools的环境搭建,且激活菊花hw的无线调试555(不代表有这个开关)或者在无网络的情况下使用shizuku

-----

# 操作

1. 下载谷歌 [点击下载](https://developer.android.com/tools/releases/platform-tools?hl=zh-cn) [Windows直达下载](https://dl.google.com/android/repository/platform-tools-latest-windows.zip?hl=zh-cn) [Mac直达下载](https://dl.google.com/android/repository/platform-tools-latest-darwin.zip?hl=zh-cn) [Linux直达下载](https://dl.google.com/android/repository/platform-tools-latest-linux.zip?hl=zh-cn) Platform-Tools调试工具到本地

   ![image-20260802162050378](adb-pl.assets/image-20260802162050378.png)

2. 将下载的压缩包`Platform-Tools调试工具`解压 ( 不会找，教程或下方其他工具 )

3. 将解压好的文件夹放到你想存放的位置（可不操作）

4. 将[项目](https://github.com/QFBMY/adb-quick-operations) 或[小飞机高速下载](https://share.feijipan.com/s/I6guIm8p?code=jznb) 中的`adb添加到环境变量，ADB5555`存入到**Platform-Tools文件夹**中,并以**管理员的身份**运行这个脚本`adb添加到环境变量`即可完成环境搭建

5. 将手机插入电脑中

- 进入手机的关于手机多次点击版本号,即可进入开发者模式

- 进入开发者模式后,以自己手机品牌型号打开ADB模式(不懂就谷歌或DeepSeek)

- 菊花机型需打开  连接USB时总是弹出提示  "仅充电"模式下允许ADB 调试

6.使用项目中的''ADB5555'' 即可完成 被砍了无线调试下 打开端口及无网络的情况下使用shizuku

<img src="adb-pl.assets/Screenshot_20260802_162721.jpg" alt="Screenshot_20260802_162721" style="zoom: 25%;" />

## 其他工具

- 解压缩软件：bandzip6.29 当前版本是这款软件的最后一个免费版本
  [Bandzip6.29 最后的无广告免费版（非破解） - 吾爱破解 - 52pojie.cn](https://www.52pojie.cn/thread-1609663-1-1.html)

  <img src="README.assets/PixPin_2026-12-14_14-44-26.png" alt="PixPin_2026-12-14_14-44-26" style="zoom: 67%;" />

- 快速打开环境变量后台启动器：[Lucy快速启动-更新记录&下载地址](https://www.yuque.com/lucy/lucy/record) 

- 手机投屏到电脑工具：[Releases · Genymobile/scrcpy](https://github.com/Genymobile/scrcpy/releases/) 

