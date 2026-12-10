# 中考必备

## 📥 下载安装包

**[点击下载最新版 APK](https://github.com/qwz385/zhongkao-bibei/releases/latest)**（安卓手机下载后直接安装；打不开上面的链接就到仓库右侧 Releases 里下载）

一个给初中生用的中考复习安卓 App：九科考点、历史时间线、刷题与错题本，全部装在一个 WebView 单文件页面里，不用 Gradle 就能构建。

## 功能

- **九科考点**：语文、数学、英语、物理、化学、生物、地理、历史、道法共 366 条内置考点，按年级（七→八→九）、上下册、单元排序分组，可按年级和「作文」筛选
- **历史时间线**：中国史 142 个事件、外国史 65 个事件，均从原始人讲起；顶部有「今年是重要事件几周年」卡片
- **刷题与错题本**：72 道题带分步解答，答错自动进错题本，答完自动换新题
- **作文**：语文范文 9 篇（604–672 字）、英语范文 9 篇（108–132 词），均标注实际字数/词数
- **中考倒计时、每日打卡、今日干货、收藏、学习统计、番茄钟、全局搜索、导出 Markdown**
- **远程干货更新**：App 启动或点「刷新干货」时拉取一份 JSON，把新考点、新题、今日干货合并进列表，不用发新版安装包

## 构建

不用 Gradle，手工用 Android SDK 工具链构建。需要 JDK 17 和 Android SDK（platform android-34 + build-tools 34.0.0）：

```bash
export JAVA_HOME=/path/to/jdk-17
export ANDROID_HOME=/path/to/android-sdk
./build.sh
```

产物是根目录下的 `zhongkao-bibei.apk`。签名默认用本地自动生成的 `debug.keystore`（密码 `android`），正式发布请用自己的 keystore：

```bash
KEYSTORE=/path/to/release.keystore KEYSTORE_PASSWORD=xxxx ./build.sh
```

也可以直接用 `BT`（build-tools 目录）和 `AJAR`（android.jar 路径）覆盖工具位置。

## 文件说明（扁平布局）

| 文件 | 说明 |
|---|---|
| `index.html` | 全部界面、样式、考点/题目/时间线数据都在这一个文件里 |
| `MainActivity.java` | WebView 壳，加载 `file:///android_asset/index.html` |
| `AndroidManifest.xml` | 包名 `com.muse.zhongkao`，仅 INTERNET 权限 |
| `ic_launcher.png` | 应用图标 |
| `build.sh` | 组装目录结构并用 aapt2/javac/d8/zipalign/apksigner 构建签名 |
| `zhongkao-data.json` | 远程干货数据样例（见下） |

## 远程干货数据

`index.html` 里的 `REMOTE_URL` 指向一份公开 JSON（当前是作者维护的 gist）。格式见仓库里的 `zhongkao-data.json`：

```json
{
  "version": 1,
  "updatedAt": "2026-12-10",
  "daily":     [{ "date": "2026-12-10", "title": "…", "body": "…" }],
  "points":    [{ "id": "…", "s": "地理", "g": "七上", "u": "第四章 · 天气与气候", "t": "标题", "c": "内容，\\n 换行" }],
  "questions": [{ "id": "…", "s": "物理", "q": "题干", "o": ["A","B","C","D"], "a": 0, "e": "解析", "st": ["步骤1", "步骤2"] }]
}
```

- `s` 学科，`g` 年级（`七上`/`七下`/`八上`/`八下`/`九年级` 等），`u` 单元，`t` 标题，`c` 内容
- Fork 后想用自己的数据源，把 `REMOTE_URL` 改成你自己的 JSON 地址即可；不想用远程更新，把它改成空字符串

## 许可证

MIT，见 [LICENSE](LICENSE)。

## 打赏

干货不易，觉得有用就支持一下吧 ❤️

<p>
  <img src="donate-wechat.jpg" width="260" alt="微信收款码">
  <img src="donate-alipay.jpg" width="260" alt="支付宝收款码">
</p>
