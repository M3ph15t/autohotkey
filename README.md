# AutoHotkey scripts

**English** · [Deutsch](README.de.md)

Small AutoHotkey scripts for everyday use. Currently included:

| Script | Purpose |
|---|---|
| `CapsLockDelay.ahk` | Caps Lock acts as Shift while the key is held for less than a second; only after one second does it turn Caps Lock on. A short press turns it off again. |
| `linux/keyd.conf` | The same for Linux, as a [keyd](https://github.com/rvaiya/keyd) rule, see [Linux](#linux). |

## CapsLockDelay.ahk

**Problem:** It's easy to hit Caps Lock by accident when you meant to press Shift, and everything
you type ends up in capitals.

**Solution:** The script intercepts the Caps Lock key:

- **Under 1 second** (default `HOLD_SECONDS := 1.0`): the key acts as Shift, for as long as you hold
  it down.
- **After 1 second**: Shift is released and Caps Lock turns on, with a brief tooltip at the mouse
  pointer (German on German Windows, otherwise English).
- **While Caps Lock is on**: any press, however short, turns it off right away.

**Requirements:** [AutoHotkey v2](https://www.autohotkey.com/) (the script uses `#Requires AutoHotkey v2.0`).

**Setup:** Put the script in a folder and create a shortcut to it in your Startup folder
(`%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup`). It then starts when you sign in.

**Settings:** Change the delay with `HOLD_SECONDS` (in seconds) at the top of the script.

**Administrator windows:** To work there too, the script restarts itself with
`AutoHotkey64_UIA.exe`. If that file is missing, Caps Lock switches right away in those windows, as usual.

**Known limits:** The script only handles the Caps Lock key. All other keys and modifiers are left
alone. Tested on Windows 11.

## Linux

`linux/keyd.conf` does the same on Linux with [keyd](https://github.com/rvaiya/keyd). keyd works
below the desktop, so the rule applies in every program, including those running as root. Tested with
keyd 2.6.0 on KDE Plasma 6 (Wayland).

1. Install keyd, on Arch Linux with `sudo pacman -S keyd`.
2. Copy the rule. If you already have an `/etc/keyd/default.conf`, only add the `capslock` line to its
   `[main]` section instead:

   ```sh
   sudo install -Dm644 linux/keyd.conf /etc/keyd/default.conf
   sudo systemctl enable keyd
   sudo systemctl restart keyd
   ```

3. Turn on the keyboard option **Shift cancels Caps Lock** (`shift:breaks_caps`). In KDE it is in the
   keyboard settings under "Compatibility options". Without it, a short press does not turn Caps Lock
   off.

**Settings:** The delay is the `1000` (milliseconds) in the `capslock` line. Run `sudo keyd reload`
after changing it.

**If the keyboard hangs:** Backspace + Escape + Enter stops keyd.

**Differences from Windows:**

- A short press turns Caps Lock off when you release the key, not when you press it.
- The normal Shift keys turn Caps Lock off, too.
- If you type while holding the key, it stays Shift, even after one second.
- There is no tooltip.
- Caps Lock plus mouse click: Shift is only sent once keyd sees the click, so the first click may
  arrive without Shift.

## License

MIT, see [LICENSE](LICENSE).
