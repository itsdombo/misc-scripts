Add-Type -TypeDefinition @"
using System;
using System.Runtime.InteropServices;
public class Win32 {
    [DllImport("user32.dll")] public static extern IntPtr GetForegroundWindow();
    [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr hWnd, int nCmdShow);
    [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr hWnd);
    [DllImport("user32.dll")] public static extern bool IsIconic(IntPtr hWnd);
}
"@

$claude = Get-Process "claude" -ErrorAction SilentlyContinue | Where-Object { $_.MainWindowHandle -ne 0 } | Select-Object -First 1

if ($claude) {
    $hwnd = $claude.MainWindowHandle
    $fg = [Win32]::GetForegroundWindow()

    if ($fg -eq $hwnd) {
        # Claude is focused — minimize it
        [Win32]::ShowWindow($hwnd, 6) | Out-Null
    } else {
        # Claude exists but isn't focused — restore and bring to front
        [Win32]::ShowWindow($hwnd, 9) | Out-Null
        [Win32]::SetForegroundWindow($hwnd) | Out-Null
    }
} else {
    # Claude isn't running — launch it
    $paths = @(
        "$env:LOCALAPPDATA\AnthropicClaude\claude.exe",
        "$env:PROGRAMFILES\AnthropicClaude\claude.exe",
        "$env:PROGRAMFILES(X86)\AnthropicClaude\claude.exe"
    )
    $exe = $paths | Where-Object { Test-Path $_ } | Select-Object -First 1
    if ($exe) {
        Start-Process $exe
    } else {
        # Fallback: find it from running processes history or shell:AppsFolder
        Start-Process "shell:AppsFolder\$(Get-StartApps | Where-Object {$_.Name -like '*Claude*'} | Select-Object -First 1 -ExpandProperty AppID)"
    }
}
