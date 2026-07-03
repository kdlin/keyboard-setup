# keyboard-setup

My portable keyboard remap: **Caps Lock = Esc on tap, Ctrl on hold.**

Powered by [dual-key-remap](https://github.com/ililim/dual-key-remap). This repo just carries my
`config.txt` plus a script that installs the tool and applies it, so I can set up any Windows
machine in one command.

## Install (any Windows machine)

```powershell
git clone https://github.com/kdlin/keyboard-setup.git
cd keyboard-setup
powershell -ExecutionPolicy Bypass -File .\setup.ps1
```

That downloads dual-key-remap, applies my config, starts it, and adds it to login startup.

## What the config does

```
remap_key=CAPSLOCK
when_alone=ESCAPE   # tap Caps  -> Escape
with_other=CTRL     # hold Caps -> Ctrl (Caps+P = Ctrl+P, Caps+Backspace = delete word, etc.)
```

## Notes

- **Elevated windows:** to make the remap work inside admin apps (Task Manager, Registry Editor),
  run `%LOCALAPPDATA%\dual-key-remap\add-to-startup.bat` as Administrator once, then remove the
  Startup shortcut so you don't run two instances.
- **Work/corporate machines:** managed endpoints may block release downloads, scheduled tasks, or
  low-level keyboard hooks (EDR can flag them as keyloggers). Check your acceptable-use policy first.
- **Uninstall:** kill the `dual-key-remap` process, delete the Startup shortcut, and remove
  `%LOCALAPPDATA%\dual-key-remap`.
