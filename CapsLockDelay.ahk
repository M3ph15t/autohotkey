#Requires AutoHotkey v2.0
#SingleInstance Force

; Caps Lock schaltet erst um, wenn die Taste so lange gehalten wird:
HOLD_SECONDS := 1.0

; Kurzes Antippen (< HOLD_SECONDS) wirkt als Shift.
*CapsLock:: {
    Send("{Shift down}")

    ; KeyWait gibt 1 zurück, wenn die Taste vor Ablauf losgelassen wurde
    if KeyWait("CapsLock", "T" HOLD_SECONDS) {
        Send("{Shift up}")
        return
    }

    ; Taste gehalten: Shift endet, Caps Lock umschalten
    Send("{Shift up}")

    newState := !GetKeyState("CapsLock", "T")
    SetCapsLockState(newState ? "On" : "Off")

    ; Kurzes Feedback am Mauszeiger
    ToolTip(newState ? "CAPS LOCK AN" : "Caps Lock aus")
    SetTimer(() => ToolTip(), -1200)

    ; Warten, bis die Taste losgelassen wird (kein Auto-Repeat)
    KeyWait("CapsLock")
}
