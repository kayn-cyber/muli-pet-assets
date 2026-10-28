# 暮栗 · Muli

根据生活照定制的二次元 Q 版 ChatGPT Work pet。深棕长发、棕色大眼、银色耳环与卡其外套，采用大头小身的简洁动画画风。

![完整动作预览](previews/all-states.gif)

## 素材

| 路径 | 内容 |
| --- | --- |
| `assets/character.png` | 透明背景角色主形象 |
| `assets/spritesheet-v2.png` | 最终 v2 透明精灵图，1536×2288，8列×11行 |
| `previews/` | 九种状态 GIF、完整动作 GIF/MP4、视线循环与静帧 |
| `source/strips/` | 已选定的动作和视线原始条带 |
| `source/frames/` | 基础动作提取帧 |
| `prompts/` | 生成提示词与修复模板 |
| `validation/` | 结构、动作质量和方向盲检记录 |

每格为 192×208 像素，共 73 个有效帧，包含九种状态和十六个视线方向。基础状态依次为待机、右跑、左跑、挥手、跳跃、失落、等待、思考与检查结果。

使用内置 ImageGen 生成，配合 Pets bundled pipeline 提取、组装和验证。最终精灵图已通过 Pets preflight、结构与质量检查，以及三名独立评审的方向盲检。

最终精灵图 SHA-256：`b02616d5eeeedc1fbf0df14e6d5bb934378b3b6ac1bc977a1e4e84a2440b0dee`

本仓库整理最终采用的生成素材；生活照、包含生活照的参考拼图以及弃用版本保留在本地制作记录中。

## DSH 高清版本

新增 [DSH 高清角色包](dsh-hd/README.md)：1280×720 透明 WebM、十组关键姿势动画、原生 RGBA PNG 母帧及安装说明。角色有效像素高度约为旧运行版的三倍。

![清晰度对比](dsh-hd/preview/resolution-comparison.png)
