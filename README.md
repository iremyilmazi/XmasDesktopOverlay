# 🎄 Xmas Desktop Overlay (Windows) — Ctrl+Alt+T Toggle

A tiny, click-through, always-on-top Christmas overlay for Windows (realistic trees + blinking bulbs + animated snow).  
Runs with **built-in Windows PowerShell** (no extra apps).

## 📸 Demo (GIF / MP4)

### GIF (recommended)
Put a GIF under `assets/demo.gif` and add this:

```md
![Demo](assets/demo.gif)
```

### MP4
GitHub README does not reliably autoplay MP4 inline everywhere. Best practice is:
- upload `assets/demo.mp4`
- and link it:

```md
[▶ Watch the demo video (MP4)](assets/demo.mp4)
```

If you want it embedded, you can try HTML (works in many contexts, not all):

```html
<video src="assets/demo.mp4" controls muted playsinline width="520"></video>
```

## ✨ Features
- Always-on-top overlay (stays above all apps)
- Click-through (doesn't block clicks)
- Toggle with **Ctrl + Alt + T**
- Realistic bulb glow + pulsing halos
- Animated snow (depth layers)
- Sits above the taskbar (bottom-right)

## ✅ Requirements
- Windows 10/11
- Windows PowerShell (built-in)
- Run with **STA** mode

## 🚀 Run
Open PowerShell in the repo folder:

```powershell
powershell -STA -NoProfile -ExecutionPolicy Bypass -File ".\xmas-tree.ps1"
```

Then press **Ctrl + Alt + T** to show/hide the overlay.

## 🧰 Run at startup (Windows auto-start)

### Option A — Startup folder (simplest)
1. Press **Win + R**
2. Type:
   ```
   shell:startup
   ```
3. Create a **shortcut** in this folder.

Shortcut target (recommended):

```text
powershell.exe -WindowStyle Hidden -STA -NoProfile -ExecutionPolicy Bypass -File "C:\FULL\PATH\TO\xmas-tree.ps1"
```

### Option B — Task Scheduler (more reliable + hidden)
1. Open **Task Scheduler**
2. Click **Create Task...**
3. **General**
   - Name: `Xmas Desktop Overlay`
   - Check: **Run only when user is logged on**
   - (Optional) Check: **Run with highest privileges**
4. **Triggers**
   - New → Begin the task: **At log on**
5. **Actions**
   - New → Action: **Start a program**
   - Program/script: `powershell.exe`
   - Add arguments:

```text
-WindowStyle Hidden -STA -NoProfile -ExecutionPolicy Bypass -File "C:\FULL\PATH\TO\xmas-tree.ps1"
```

6. Save.

## ⌨️ Change hotkey
Hotkey is defined here:

```powershell
$VK_T = 0x54  # T
# MOD_CONTROL + MOD_ALT
```

If it conflicts, change `$VK_T` to another key (e.g. `Y` => `0x59`).

## 🔒 Security Note
This repo uses a PowerShell script that loads WPF assemblies and registers a hotkey.
Read the code before running.

## 📄 License
MIT
