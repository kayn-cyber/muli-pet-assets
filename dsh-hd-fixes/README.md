# 闪淡诊断与待机时序修订

## 检查结果

原待机视频完整解码共 58 帧，无空白帧或全白帧，角色不透明区域的 alpha 基本稳定在254附近。

参考的 DSH 当前源码在网页和桌面端均对宠物视频使用0.18秒 opacity过渡，换段时新层淡入、旧层同时淡出。两个相同不透明像素各自opacity为0.5时，叠加后的alpha是0.75，会露出更多桌面背景，表现为整只宠物短暂变淡。这与用户描述高度吻合，但尚未在用户实际安装的插件版本中复现确认。

- 桌面样式：[runtime/electron-helper/index.html](https://github.com/PC2005-cloud/dsh-pet/blob/main/dsh-pet/runtime/electron-helper/index.html)
- 切换逻辑：[sprite/playback.js](https://github.com/PC2005-cloud/dsh-pet/blob/main/dsh-pet/runtime/electron-helper/sprite/playback.js)
- 网页样式：[src/client/pet/css.ts](https://github.com/PC2005-cloud/dsh-pet/blob/main/dsh-pet/src/client/pet/css.ts)

## 本目录内容

- `idle-timing-revised.webm`：复用已有高清姿势，睁眼时反向经过半闭眼帧，并让首尾使用完全相同的像素，延长待机时间以减少换段频率。**仍是关键姿势动画，不是连续生成视频，不能解决整套动作缺少中间动作的问题。**
- `idle-timing-revised.gif`：独立播放的时序预览。
- `disable-pet-opacity-fade.patch`：针对参考源码的可选补丁，只关闭宠物视频切换的opacity过渡。已准备为可审阅补丁，未修改用户已安装的插件。
- `revision-report.json`：修订范围与边界。

## 使用

待机样片可单独打开预览。想试用时，先备份现有`idle.webm`，再将`idle-timing-revised.webm`复制并命名为`idle.webm`，替换角色包中该文件后重载素材。

关闭播放器淡入需要修改DSH插件本体；不能靠替换宠物视频彻底解决。补丁适配本次参考源码，不保证可直接套用其他安装版本。源码用户可在匹配版本的仓库中`git apply --check`后应用，再按上游文档重新构建并重启；npm安装版应先确认实际版本与构建产物路径。

整套动作若要自然连续，需要连续源视频或密集一致的中间姿势。简单提高封装帧率不会增加动作信息；强行光流补帧也可能造成手部和发梢形变。
