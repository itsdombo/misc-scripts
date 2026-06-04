# misc-scripts
 
Here's a list of scripts I've made to fix small annoyances on my own devices. Feel free to use and adapt them to your needs.
 
---
 
## Glossary
 
- ### [toggle-claude](#toggle-claude)
###### *Bind a keyboard shortcut to toggle the Claude desktop app open/closed*

---
 
## toggle-claude
 
### Motivation
 
Windows Copilot gets a dedicated hardware button on newer keyboards that toggles it open and closed. I wanted the same experience for Claude, but without losing the functionality of the Right Ctrl key. This script maps **Right Ctrl + .** to toggle Claude while keeping Right Ctrl working normally as a modifier in every other combination.
 
### Prerequisites
 
- [Claude desktop app](https://claude.ai/download)
- [Microsoft PowerToys](https://github.com/microsoft/PowerToys/releases)

> [!NOTE]  
> This has only been tested on Windows 11. It should theoretically work for Windows 10 as well. Please feel free to open a pull request and change this message if you have had success on Windows 10.

### Steps
 
1. **Copy the scripts:** place both files in the same folder, e.g. `C:\Scripts\toggle_claude\`
   - `toggle_claude/toggle_claude.ps1`
   - `toggle_claude/toggle_claude.vbs`
2. **Open PowerToys** → **Keyboard Manager** → **Remap a shortcut** → click **+**
3. **Set the shortcut:**
   - Shortcut: `Right Ctrl + .`
        - You can set this to any other key combination that you please.
   - Action: `Run Program`
   - Program: `C:\Windows\System32\wscript.exe`
   - Args: `"C:\Scripts\toggle_claude\toggle_claude.vbs"`
4. Click **OK**
5. **Enable Run at startup** — PowerToys → General → Run at startup, so the shortcut persists across reboots.
> If you place the scripts in a different folder, update the path inside `toggle_claude.vbs` to match.
 
---
 
## License
 
Free to use and modify for personal or commercial use. Just don't sell it as-is. This repo is licensed under the [MIT License](https://opensource.org/licenses/MIT).