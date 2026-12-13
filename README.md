# PUKEY 女神 · Fam 角色替换 MOD

把《酒鬼女神的酒诡 / **PUKEY GODDESS SHOT TRICK**》里陪酒娘 **Fam** 的 34 段动画，
换成实拍素材里抠出来的人物。

[![点击播放 42 秒宣传片](docs/poster.jpg)](docs/promo.mp4)

**[▶ 观看宣传片](docs/promo.mp4)**：原片 → 抠像 → 游戏内效果，三段对照。

> 初版（v0.1）· 34 个 MP4 · 2560×1440 / 24fps / 纯绿底 · 共约 21 MB

---

## 它做了什么

![四段素材拼图](docs/preview.png)

游戏里 Fam 的四组动作，按文件替换成同长度的自制 MP4：

| 素材片段 | 动作含义 | 被替换的游戏文件 |
|---|---|---|
| clip1（69 帧） | 待机 · 主 | `STANDBY_A_TYPEA_20261014/` 全部 16 个（01–15 + MABATAKI） |
| clip4（167 帧） | 待机 · 副 | `T_FAM_STANDBY_A_TYPEB`、`_02`、`TYPEC_01/03/04/05/06/07` |
| clip2（73 帧） | 举杯 | `T_FAM_CHEERS_A_TYPEA`、`_Still`、`_TYPEB`、`_TYPEC_01` |
| clip3（101 帧） | 喝 | `T_FAM_DRINK_A_TYPEA_01/02`、`_TYPEC_01/02`、`DRINK_B_TYPEA_01/02` |

合计 34 个文件，每个都与原片一一对齐时长。

## 规格

| 项目 | 值 |
|---|---|
| 容器 / 编码 | MP4 / H.264（avc1，High profile） |
| 分辨率 | 2560 × 1440 |
| 帧率 | 24 fps |
| 背景 | 纯绿 RGB(0, 255, 0)，交给游戏材质抠绿 |
| 音轨 | 静音 AAC 48 kHz |
| 构图 | 人物顶部居中、身体填满画面（按每段动作的实际占位单独裁切） |

## 安装

**前置**：游戏里要已经装好 **UE4SS** 和 **MovieSwap** 两个 MOD，本 MOD 只提供视频素材，不包含它们。

| 前置 MOD | 仓库地址 | 说明 |
|---|---|---|
| **UE4SS** | <https://github.com/UE4SS-RE/RE-UE4SS> | 游戏脚本注入框架，下载 Release 里的 `UE4SS_v*.zip` |
| **MovieSwap** | <https://github.com/Gaiser147/PUKEY-Mods> | 视频替换 MOD，在仓库的 `Mods/MovieSwap/` 目录；同一仓库还有 FamSwap 等 |

按上面两个仓库各自 README 装好之后，`ue4ss\Mods\MovieSwap\` 目录应该已经存在，再装本 MOD。

### 方式一：一键脚本

双击 `install.bat`，按提示粘贴游戏根目录（例如
`D:\Program Files (x86)\Steam\steamapps\common\PUKEY_GODDESS_SHOT_TRICK`）。

也可以直接带参数跑，跳过提问：

```bat
install.bat "D:\Steam\steamapps\common\PUKEY_GODDESS_SHOT_TRICK"
```

### 方式二：手动

把仓库里的 `Mods/MovieSwap/Movies` 整个复制到：

```
<游戏>\PUKEY_GODDESS_SHOT_TRICK\Binaries\Win64\ue4ss\Mods\MovieSwap\
```

合并后路径应为 `MovieSwap\Movies\Bacchus\Movie\Fam\...`。

### 最后一步：确认开关

打开 `ue4ss\Mods\mods.txt`，确认：

```
MovieSwap : 1
FamSwap : 0
```

**FamSwap 必须是 0** —— 它的桌面模式会把视频替换成静态图，覆盖掉本 MOD。
进游戏坐到牌桌即可看到；游戏已开着时按 **F11** 重新扫描。

## 卸载

### 一键卸载

双击 `uninstall.bat`，按提示粘贴游戏根目录，确认后执行：

```bat
uninstall.bat "D:\Steam\steamapps\common\PUKEY_GODDESS_SHOT_TRICK"
:: 追加 --yes 可跳过确认
uninstall.bat "D:\Steam\...\PUKEY_GODDESS_SHOT_TRICK" --yes
```

它只删除**本 MOD 自带的那 34 个文件**（清单见 `uninstall-manifest.txt`，与 `Mods/` 目录一一对应），
然后清理删空后的 `STANDBY_A_TYPEA_20261014` 子目录。

- 不会碰 `mods.txt`，也不动 UE4SS / MovieSwap 本体；
- 不会碰其它 MOD 放进 `Fam` 目录的视频（按清单精确比对，不按通配符删）；
- 游戏正在运行时可能删不掉，脚本会提示你退出后再跑一次。

卸载后进游戏按 **F11**（或重启游戏），Fam 即恢复原版动画。

### 手动卸载

删掉 `ue4ss\Mods\MovieSwap\Movies\Bacchus\Movie\Fam` 下所有 `T_FAM_*` 与
`STANDBY_A_TYPEA_20261014` 即可（或在安装前先备份该目录）。

## 想换成自己的素材

本仓库是「素材包」，不含生成脚本。流程很简单，自己复现即可：

1. 把每段动作抠像成带 alpha 的 PNG 序列（任意抠像工具 / 分割模型都行）；
2. 按原片构图裁切，缩放到 **2560×1440**，底部对齐；
3. 背景填纯绿 `RGB(0,255,0)`，导出 **H.264 + 静音音轨**；
4. 帧数与原片一致（用 `ffprobe` 看原文件帧数），文件名保持不变。

绿边小技巧：直接 chroma key 会在暗底上留一圈荧光绿描边。先算出 alpha，
再把绿通道按 `min(G, max(R,B))` 压制，alpha 收边 1px，边缘就干净了。

## 已知不足

- 原片 836×480，放大到 2560×1440 有软化；牌桌远景下基本看不出来，凑近看偏糊。
- 台面遮挡处没有下半身，靠游戏里的牌桌挡住，属正常。
- 原片首尾各有 3 帧纯黑，对应输出为全透明帧，游戏里表现为极短暂的空镜。
- 绿幕素材本身带运动模糊，挥手等快速动作的瞬间可能有半透明绿边（已在宣传片 40s 处可见）。

## 致谢与声明

- 游戏素材版权归 **PUKEY** 及原开发方所有，本仓库**不包含**任何游戏原始文件。
- 视频内容为 MOD 作者自备的实拍素材，**包含真人影像**，仅授权用于本 MOD 的个人游玩；
  请勿二次分发人物影像或用于商业用途。
- 本项目为粉丝自制，与游戏开发商无关联。使用时请自行备份存档与原始视频。

---

## English

A character-swap mod for **PUKEY GODDESS SHOT TRICK**: replaces the hostess `Fam`'s 34
animations with a cut-out performer, rendered as 2560×1440 / 24 fps / pure-green-screen
H.264 clips so the game's chroma key picks it up.

Requires **UE4SS** (<https://github.com/UE4SS-RE/RE-UE4SS>) and **MovieSwap**
(<https://github.com/Gaiser147/PUKEY-Mods>, under `Mods/MovieSwap/`) already installed.

Install: run `install.bat "D:\...\PUKEY_GODDESS_SHOT_TRICK"` (or copy
`Mods/MovieSwap/Movies` into `<game>\PUKEY_GODDESS_SHOT_TRICK\Binaries\Win64\ue4ss\Mods\MovieSwap\`),
then set `MovieSwap : 1` and `FamSwap : 0` in `ue4ss\Mods\mods.txt` (FamSwap's desk mode overwrites
the videos with static images). Press **F11** in-game to rescan.

Uninstall: run `uninstall.bat "<game root>"` — it removes exactly the 34 files listed in
`uninstall-manifest.txt` and prunes the empty folders it leaves behind. It never touches
`mods.txt`, UE4SS, MovieSwap itself, or videos added by other mods.

No game assets are redistributed. The live-action footage is author-provided and contains a
real person — personal use of this mod only.
