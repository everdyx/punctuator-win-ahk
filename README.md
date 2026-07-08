# Punctuator AutoHotkey

这是最简单的 Windows 实现：

1. 拦截右侧 `Shift`
2. 模拟 `Shift + Left`
3. 模拟 `Ctrl + C`
4. 判断剪贴板是否是一个中文标点
5. 命中后替换并 `Ctrl + V`
6. 还原原剪贴板

## 使用

安装 AutoHotkey v2 后，双击：

```text
Punctuator.ahk
```

托盘菜单支持：

- `Enabled`
- `Start with Windows`
- `Exit`

## 注意

如果微软拼音仍然用 `Shift` 切换中英文，建议在输入法设置里关闭或改成 `Ctrl`，这样右 Shift 可以稳定交给 Punctuator 使用。
