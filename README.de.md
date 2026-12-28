# AutoHotkey-Skripte

[English](README.md) · **Deutsch**

Kleine AutoHotkey-Skripte für den Alltag. Aktuell enthalten:

| Skript | Zweck |
|---|---|
| `CapsLockDelay.ahk` | Caps Lock wirkt als Shift, solange die Taste unter einer Sekunde gehalten wird; erst nach einer Sekunde geht Caps Lock an. Kurzes Drücken schaltet es wieder aus. |
| `linux/keyd.conf` | Dasselbe für Linux als Regel für [keyd](https://github.com/rvaiya/keyd), siehe [Linux](#linux). |

## CapsLockDelay.ahk

**Problem:** Caps Lock wird versehentlich getippt und schaltet die Großschreibung um – das ist
besonders ärgerlich, wenn man versehentlich die Taste drückt, während man eigentlich Shift
will.

**Lösung:** Das Skript fängt die Caps-Lock-Taste ab und verhält sich so:

- **Unter 1 Sekunde** (Standard `HOLD_SECONDS := 1.0`): die Taste wirkt als Shift – der Shift
  bleibt so lange gedrückt, wie die Caps-Lock-Taste gehalten wird.
- **Ab 1 Sekunde**: der Shift endet, Caps Lock geht an, mit kurzem Tooltip-Feedback
  am Mauszeiger (deutsch auf deutschem Windows, sonst englisch).
- **Solange Caps Lock an ist**: schon kurzes Drücken schaltet es sofort aus.

**Voraussetzungen:** [AutoHotkey v2](https://www.autohotkey.com/) (Skript nutzt `#Requires AutoHotkey v2.0`).

**Einrichtung:** Skript in einen Ordner legen und einen Link im Autostart-Ordner
(`%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup`) darauf anlegen. AutoHotkey startet
damit beim Anmelden.

**Einstellung:** Die Verzögerung steht oben im Skript in `HOLD_SECONDS` (in Sekunden).

**Fenster mit Adminrechten:** Damit das Skript auch dort wirkt, startet es sich mit
`AutoHotkey64_UIA.exe` neu. Fehlt diese Datei, wirkt Caps Lock in solchen Fenstern wie gewohnt sofort.

**Bekannte Grenzen:** Das Skript fängt nur die Caps-Lock-Taste ab. Andere Tasten und
Modifikatoren bleiben unberührt. Das Verhalten ist auf Windows 11 getestet.

## Linux

`linux/keyd.conf` macht unter Linux dasselbe mit [keyd](https://github.com/rvaiya/keyd). keyd arbeitet
unterhalb der Oberfläche, die Regel wirkt also in jedem Programm, auch in solchen mit Root-Rechten.
Getestet mit keyd 2.6.0 unter KDE Plasma 6 (Wayland).

1. keyd installieren, unter Arch Linux mit `sudo pacman -S keyd`.
2. Regel kopieren. Gibt es schon eine `/etc/keyd/default.conf`, stattdessen nur die Zeile `capslock`
   in deren Abschnitt `[main]` übernehmen:

   ```sh
   sudo install -Dm644 linux/keyd.conf /etc/keyd/default.conf
   sudo systemctl enable keyd
   sudo systemctl restart keyd
   ```

3. Tastaturoption **Umschalttaste deaktiviert Feststelltaste** (`shift:breaks_caps`) einschalten. In
   KDE steht sie in den Tastatureinstellungen unter „Optionen zur Kompatibilität“. Ohne sie schaltet
   kurzes Drücken Caps Lock nicht aus.

**Einstellung:** Die Verzögerung ist die `1000` (Millisekunden) in der Zeile `capslock`. Nach einer
Änderung `sudo keyd reload` ausführen.

**Falls die Tastatur hängt:** Rücktaste + Esc + Eingabe beendet keyd.

**Unterschiede zu Windows:**

- Kurzes Drücken schaltet Caps Lock beim Loslassen aus, nicht schon beim Drücken.
- Auch die normalen Shift-Tasten schalten Caps Lock aus.
- Wer beim Halten tippt, behält Shift, auch nach einer Sekunde.
- Es gibt keinen Hinweis am Mauszeiger.
- Caps Lock plus Mausklick: Shift wird erst gesendet, wenn keyd den Klick sieht. Der erste Klick kann
  daher ohne Shift ankommen.

## Lizenz

MIT, siehe [LICENSE](LICENSE).
