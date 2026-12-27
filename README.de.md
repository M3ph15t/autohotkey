# AutoHotkey-Skripte

[English](README.md) · **Deutsch**

Kleine AutoHotkey-Skripte für den Alltag. Aktuell enthalten:

| Skript | Zweck |
|---|---|
| `CapsLockDelay.ahk` | Caps Lock wirkt als Shift, solange die Taste unter einer Sekunde gehalten wird; erst nach einer Sekunde geht Caps Lock an. Kurzes Drücken schaltet es wieder aus. |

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

## Lizenz

MIT, siehe [LICENSE](LICENSE).
