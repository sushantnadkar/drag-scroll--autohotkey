/*
Mouse Scroll v04 
by Mikhail V., 2021 
tested on Windows 10, AHK 1.1.28
*/

#SingleInstance force
#NoEnv  ; Recommended for performance and compatibility with future AutoHotkey releases.
SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.

running := 0

; === User settings ===
swap := false 
; swap := true 				; swap scroll direction

; horiz := false 
horiz := true 				; use horizontal movement as input

k := 2					; scroll speed coefficient (higher k means higher speed)

; === Internal settings ===
scrollsLimit := 15			; max amount of scroll at once 
S := 12						; unit distance (higher S = lower speed)
T := 30					; scan frequency in MS (

; ==============

dy := 0
dyTotal := 0
scrollsTotal := 0

; #if running
loop 
{
	sleep %T%

	if (running) {
		mousegetpos, mx, my

		; --- Vertical scrolling ---
		dy := k * (my - myLast)
		dyTotal := dyTotal + dy
		scrollsY := dyTotal // S
		dyTotal := dyTotal - scrollsY * S
		directionY := (scrollsY >= 0) ^ swap
		scrollsNY := abs(scrollsY)
		scrollsTotal := scrollsTotal + scrollsNY
		nY := min(scrollsNY, scrollsLimit)
		if (nY > 0) {
			if (directionY = 1)
				send, {wheeldown %nY%}
			else
				send, {wheelup %nY%}
		}

		; --- Horizontal scrolling ---
		dx := k * (mx - mxLast)
		dxTotal := dxTotal + dx
		scrollsX := dxTotal // S
		dxTotal := dxTotal - scrollsX * S
		directionX := (scrollsX >= 0) ^ swap
		scrollsNX := abs(scrollsX)
		scrollsTotal := scrollsTotal + scrollsNX
		nX := min(scrollsNX, scrollsLimit)
		if (nX > 0) {
			if (directionX = 1)
				send, {wheelright %nX%}
			else
				send, {wheelleft %nX%}
	}

		mxLast := mx
		myLast := my
	}
}

rbutton::
	running := 1
	dyTotal := 0
	dxTotal := 0
	mousegetpos, mxLast, myLast
return

rbutton up::
	running := 0
	if (scrollsTotal = 0) 
		send {rbutton}
	scrollsTotal := 0
return

; +esc:: ExitApp
