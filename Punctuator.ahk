#Requires AutoHotkey v2.0
#SingleInstance Force
#Warn

Persistent
InstallKeybdHook
SendMode "Input"
SetKeyDelay -1, -1

punctuationMap := Map(
    "。", ".",
    "，", ",",
    "、", "\",
    "？", "?",
    "！", "!",
    "：", ":",
    "；", ";",
    "（", "(",
    "）", ")",
    "【", "[",
    "】", "]",
    "《", "<",
    "》", ">",
    "“", Chr(34),
    "”", Chr(34),
    "‘", "'",
    "’", "'"
)

enabled := true

A_TrayMenu.Delete()
A_TrayMenu.Add("Enabled", ToggleEnabled)
A_TrayMenu.Check("Enabled")
A_TrayMenu.Add("Start with Windows", ToggleStartup)
if IsStartupEnabled() {
    A_TrayMenu.Check("Start with Windows")
}
A_TrayMenu.Add()
A_TrayMenu.Add("Exit", (*) => ExitApp())
TraySetIcon("shell32.dll", 174)
A_IconTip := "Punctuator"

*RShift::
{
    global enabled

    if !enabled {
        Send "{RShift down}"
        return
    }

    KeyWait "RShift"
    if A_PriorKey = "RShift" {
        Punctuate()
    }
}

*RShift Up::
{
    global enabled

    if !enabled {
        Send "{RShift up}"
    }
}

Punctuate() {
    global punctuationMap

    savedClipboard := ClipboardAll()

    try {
        A_Clipboard := ""

        Send "+{Left}"
        Sleep 80

        Send "^c"
        if !ClipWait(0.35) {
            Send "{Right}"
            return
        }

        selectedText := A_Clipboard
        if StrLen(selectedText) != 1 || !punctuationMap.Has(selectedText) {
            Send "{Right}"
            return
        }

        A_Clipboard := punctuationMap[selectedText]
        Sleep 30
        Send "^v"
        Sleep 80
    } finally {
        A_Clipboard := savedClipboard
    }
}

ToggleEnabled(*) {
    global enabled

    enabled := !enabled
    if enabled {
        A_TrayMenu.Check("Enabled")
        A_IconTip := "Punctuator: Enabled"
    } else {
        A_TrayMenu.Uncheck("Enabled")
        A_IconTip := "Punctuator: Disabled"
    }
}

ToggleStartup(*) {
    shortcutPath := A_Startup "\Punctuator.lnk"

    if FileExist(shortcutPath) {
        FileDelete shortcutPath
        A_TrayMenu.Uncheck("Start with Windows")
    } else {
        FileCreateShortcut A_ScriptFullPath, shortcutPath, A_ScriptDir
        A_TrayMenu.Check("Start with Windows")
    }
}

IsStartupEnabled() {
    return FileExist(A_Startup "\Punctuator.lnk")
}
