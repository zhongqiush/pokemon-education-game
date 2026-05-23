# 宝可梦教育游戏

这是一个可直接部署到 GitHub Pages 的单文件 H5 游戏项目。

## 网页入口

GitHub Pages 打开仓库网址时会先读取 `index.html`，它会自动跳转到：

`pokemon-education-game.html`

## 存档迁移

电脑端点击游戏右上角的“导出存档”，会得到一个 JSON 文件。

iPad 打开网页后点击“导入存档”，选择这个 JSON 文件即可恢复进度。

## GitHub Pages 设置

上传整个文件夹后，在 GitHub 仓库里进入：

`Settings` -> `Pages` -> `Build and deployment`

选择：

- Source: `Deploy from a branch`
- Branch: `main`
- Folder: `/ (root)`

保存后等待一两分钟，GitHub 会生成网页链接。
