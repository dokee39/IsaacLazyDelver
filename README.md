# Lazy Delver

Puts markers on the minimap showing where Secret Rooms and Super Secret Rooms *could* be. As you explore, the wrong ones get crossed off.

![cover](assets/isaac_lazy_delver-cover.jpg)


| ![img1](assets/isaac_lazy_delver-img1.webp) | ![img2](assets/isaac_lazy_delver-img2.webp) | ![img3](assets/isaac_lazy_delver-img3.webp) |
|-|-|-|

[Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3751630929) | [Bilibili](https://www.bilibili.com/video/BV1GQ7H6fEPv/)

## Usage

- **Hold Tab** to show the markers
- Marker colors:
  - **White** — normal Secret Room candidate
  - **Gold**  — Super Secret Room candidate
  - **Red**   — Ultra Secret Room candidate (only shows up while holding Red Key / Cracked Key / Soul of Cain)
- Marker brightness:
  - **Bright** — all adjacent rooms have been entered and the path from door to wall is passable
  - **Dim**    — some adjacent rooms haven't been explored yet
- After entering a room, if a candidate's door-to-wall path is blocked (solid wall, no door), that candidate is removed
- Bomb goes off near a door spot → if the corresponding candidate is fake, its marker is removed
- Once the real Secret Room shows up on the floor map, all fake candidates of the same type are cleared automatically

## FAQ

- Works with Repentance+? — Yes.
- Does it support Ultra Secret Rooms? — Yes.
- Is it compatible with MiniMAPI and GoodTrip? — Yes.
- Can I use it with a controller? — Just hold the button that shows the map.
- Does it support multiplayer? — No.
- What this mod is about:
  - A helper that marks possible secret room spots, so you don't have to guess as much.
  - It doesn't directly reveal the real secret room, so it has minimal impact on game balance.
  - You still need to know how secret rooms work — see the [wiki](https://bindingofisaacrebirth.wiki.gg/wiki/Secret_Room).
  - Tips: normal Secret Rooms are more likely to have three adjacent rooms; Super Secret Rooms may be close to the Boss Room ([Level Generation](https://bindingofisaacrebirth.wiki.gg/wiki/Level_Generation) says Super Secret Rooms spawn far from the starting room).

## Compatible Items & Special Handling

- Active items
    - Crystal Ball
    - Book of Secrets
    - Dad's Key
- Cards
    - XIX - The Sun
    - XXI - The World
    - Ansuz
    - Get Out Of Jail Free Card
    - Soul of Cain
- Pills
    - I Can See Forever!
- Passive items
    - Blue Map
    - X-Ray Vision
    - The Mind
    - Dog Tooth
    - YO LISTEN!
    - Spelunker Hat
- Works with the Mirrored World
- Curse of the Lost / Home / the Ascent / Greed Mode / rooms that don't show up on the map: not handled
- Handles the case where Fragmented Card / Luna causes multiple secret rooms of the same type
- Handles Dice Room / Forget Me Now resetting the floor
- Compatible with other mods like MiniMAPI / GoodTrip

## Notes

- Isaac doesn't give us any minimap API, so there's no way to freely draw on or check the minimap state. The markers can only be calculated by hand and shown when Tab is pressed.
- The candidate markers might not cover every edge case. If you run into something reproducible, let me know via an issue or in the comments.
- Normal Secret Rooms usually connect to 2 or more rooms. It's very rare for one to connect to just a single room, so the mod only marks candidates with 2+ connections — but the real Secret Room is always marked. Same goes for Ultra Secret Rooms.
- Bomb detection range is limited (roughly 80px radius); the explosion needs to happen close to the door spot to trigger removal. Using Terra / rock wave or other methods won't remove candidates.


# Lazy Delver

在小地图上标记隐藏房和超级隐藏房的**可能位置**，随探索逐步排除错误位置。

## 用法

- **按住 Tab 键** 显示标记
- 标记颜色：
  - **白色** — 普通隐藏房候选
  - **金色** — 超级隐藏房候选
  - **红色** — 究极隐藏房候选（红钥匙/红钥匙碎片/该隐的魂石持有时才显示）
- 标记亮度：
  - **明亮** — 该位置所有相邻房间均已进入过，门到墙的路径可通行
  - **暗淡** — 部分相邻房间尚未探查
- 进入房间后，若某个候选位置的门到墙路径被阻断（墙壁完整无门），该候选被移除
- 炸弹在门位附近爆炸 → 若对应的是假候选则排除标记
- 真实隐藏房在楼层地图上出现后，同类假候选自动清除

## 常见问题

- 忏悔+ 可以用吗？ — 可以
- 是否支持红隐（究极隐藏房）？ — 支持
- 是否兼容 minimapi 和 good trip？ — 兼容
- 手柄可以用吗？ — 按住显示地图的按键即可
- 支持联机使用吗？ — 不支持
- 模组定位：
  - 标记候选隐藏房的辅助工具，减轻探索负担
  - 不直接标记真实隐藏房，对游戏平衡性影响较小
  - 仍然需要熟悉隐藏房相关规则，参见 [wiki](https://isaac.huijiwiki.com/wiki/%E9%9A%90%E8%97%8F%E6%88%BF)
  - Tips: 普通隐藏房拥有三个相邻房间的概率更高, 超级隐藏房可能靠近头目房 ([楼层生成](https://isaac.huijiwiki.com/wiki/%E6%A5%BC%E5%B1%82%E7%94%9F%E6%88%90)时超隐离起始房间远)

## 兼容物品与特殊情况处理

- 主动道具
    - 水晶球
    - 秘密之书
    - 爸爸的钥匙
- 卡牌
    - XIX-太阳
    - XXI-世界
    - 诸神符文
    - 免费保释卡
    - 该隐的魂石
- 药丸
    - 我能永远看清！
- 被动道具
    - 蓝地图
    - X光透视
    - 思想
    - 狗牙
    - 嘿，听好！
    - 探窟帽
- 兼容镜像世界
- 迷途诅咒/家/回溯/贪婪模式/不在地图上的特殊房间：不处理
- 支持塔罗牌残片/月亮导致出现多个同类型隐藏房的情况
- 支持骰子房/遗忘药重置楼层的情况
- 兼容 MiniMAPI / GoodTrip 等其他模组

## 注意事项

- 由于以撒没有提供小地图相关的 API，无法自由绘制或检查小地图状态，所以只能在按下 TAB 时手动计算位置显示标记。
- 标记候选可能无法覆盖所有特殊情况，如果有确定可复现的问题欢迎提 issue 或在评论区反馈。
- 普通隐藏房一般与大于等于 2 个房间相连接，只有在极少数情况下，普通隐藏房才只与一个房间相连接，因此模组仅标记连接数大于等于二的候选位置，但保证真实隐藏房一定被标记。究极隐藏房也类似。
- 炸弹检测范围有限（半径约 80 像素），需在门位附近爆炸才能触发排除。使用地球/岩石波等其他手段不会排除候选。
