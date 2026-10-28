# 暮栗 · DSH 高清 Pet Pack

此包用于 **dsh-pet 的额外宠物种类（pet pack）**，不是 ChatGPT 内置 Pets 精灵图，也无需另写一个 DSH 宿主插件。

## 安装

1. 在 DSH 中安装并启用 `dsh-pet`。
2. 将本包 `pet/` 内的 `muli-hd-config.json` 和 `muli-hd-animation/` 复制到 `$DSH_HOME/dsh-pet/pet/`。Windows 默认是 `%USERPROFILE%\.dsh\dsh-pet\pet\`。
3. 重载桌宠配置；若新种类未出现，重启 DSH。在桌宠设置中选择「暮栗·高清」。

也可在解压目录运行 `./install.ps1`；非默认用户数据目录可传 `./install.ps1 -DshHome 'D:/your/dsh-home'`。安装器只添加此角色包，目标已存在时会停止，避免覆盖已有修改。

```text
$DSH_HOME/dsh-pet/pet/
├─ muli-hd-config.json
└─ muli-hd-animation/
   ├─ idle.webm
   ├─ wave.webm
   ├─ think.webm
   ├─ jump.webm
   ├─ run.webm
   ├─ failed.webm
   ├─ waiting.webm
   ├─ review.webm
   ├─ turn.webm
   └─ drag.webm
```

配置默认只显示桌面一只，显示宽度 640 CSS px；可在设置页更改。自动碎碎念和余额查询默认关闭，工作状态联动开启。此包不改已有主宠物配置。

## 高清规格

- **播放素材：1280×720 透明 WebM，VP9 Alpha，25 fps 视频容器。**
- 每段采用四个独立生成的关键姿势并按不同时间停留；这是逐帧关键姿势动画，不是 25 个不同姿势/秒的生成视频。
- 角色有效高度约 500 像素，比旧版约 170 像素的 ChatGPT Pets 运行角色高约 2.9 倍。
- `masters/` 保留原生生成像素密度的透明 RGBA PNG，未经缩放；`frames/` 是已注册到 1280×720 画布的逐帧 PNG。
- 播放版由原生高清像素缩小组装，未把旧版低分辨率精灵图放大。PNG 母帧采用无损保存；WebM 使用 VP9 无损编码模式，但运行视频采用 YUV420 色彩格式，因此不能将其理解为与 RGBA PNG 逐像素完全相同。
- DSH 官方逻辑画布仍为 640×360；本包采用同为 16:9 的 2 倍视频像素密度，脚底对齐 y=660（逻辑 y=330），无需修改宿主几何常量。
- DSH 在面向右时镜像视频，`run.webm` 已按其约定输出默认向左的跑动素材。

显示宽度 640 CSS px、系统 200% 缩放时，本包画布像素密度与显示需求匹配。继续放大到超过素材的有效像素密度，仍会出现放大插值。

## 内容与验证

- `pet/`：可直接复制安装的角色包。
- `masters/`：原生透明 PNG 母帧。
- `frames/`：注册后的完整视频帧。
- `preview/`：GIF 预览、状态总览和可离线打开的透明视频播放器。
- `quality-report.json`：每个动作的源像素、缩放系数、透明解码、尺寸和 SHA-256。

已检查视频可由 VP9 Alpha 解码器解码、透明通道存在、16:9 尺寸和文件引用完整；未自动安装或替换你当前运行中的 DSH 配置。最终效果还取决于你使用的 dsh-pet 版本和系统缩放。

## 参考与致谢

适配依据：

- [PC2005-cloud/dsh-pet](https://github.com/PC2005-cloud/dsh-pet)
- [额外宠物包配置](https://github.com/PC2005-cloud/dsh-pet/blob/main/CONFIG.md)
- [透明动画制作流程](https://github.com/PC2005-cloud/dsh-pet/blob/main/MAKE-YOUR-OWN-PET.md)

参考源码版本：`cf3f582aa9dcd0e9af0a3cee13a3e301d2639592`。角色基于用户照片及已确定的暮栗二次元形象，由内置 ImageGen 重新生成；未复制上游鲸鱼娘动画素材。上游代码及素材许可请见其仓库。

## 已知表现与修订

四关键姿势动画的动作连贯性有限，不能等同于连续源视频。关于用户报告的换段变淡以及待机时序修订，见[诊断与修订样片](../dsh-hd-fixes/README.md)。关闭播放器淡入的补丁未自动应用到用户插件。
