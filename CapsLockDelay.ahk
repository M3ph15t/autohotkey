#Requires AutoHotkey v2.0
#SingleInstance Force

; Caps Lock only turns on after the key has been held for this long (seconds).
; Caps Lock geht erst an, wenn die Taste so lange gehalten wird:
HOLD_SECONDS := 1.0

; Tooltip language: German on German Windows, otherwise English
; Sprache des Hinweises: Deutsch auf deutschem Windows, sonst Englisch
GERMAN := SubStr(A_Language, -2) = "07"
TEXT_ON := GERMAN ? "CAPS LOCK AN" : "CAPS LOCK ON"
TEXT_OFF := GERMAN ? "Caps Lock aus" : "Caps Lock off"

*CapsLock:: {
    ; Caps Lock is on: any press turns it off right away
    ; Caps Lock ist an: schon kurzes Drücken schaltet es sofort aus
    if GetKeyState("CapsLock", "T") {
        SwitchCapsLock(false)
        KeyWait("CapsLock")
        return
    }

    ; Caps Lock is off: a short press (< HOLD_SECONDS) acts as Shift
    ; Caps Lock ist aus: kurzes Drücken (< HOLD_SECONDS) wirkt als Shift
    Send("{Shift down}")

    ; KeyWait returns 1 if the key was released before the time ran out
    ; KeyWait gibt 1 zurück, wenn die Taste vor Ablauf losgelassen wurde
    released := KeyWait("CapsLock", "T" HOLD_SECONDS)
    Send("{Shift up}")
    if released
        return

    ; Key held: turn Caps Lock on / Taste gehalten: Caps Lock an
    SwitchCapsLock(true)

    ; Wait for the key to be released (no auto-repeat)
    ; Warten, bis die Taste losgelassen wird (kein Auto-Repeat)
    KeyWait("CapsLock")
}

SwitchCapsLock(on) {
    SetCapsLockState(on ? "On" : "Off")

    ; Brief feedback at the mouse pointer / Kurzes Feedback am Mauszeiger
    ToolTip(on ? TEXT_ON : TEXT_OFF)
    SetTimer(() => ToolTip(), -1200)
}
