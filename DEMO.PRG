/*

	Demonstration Program for BarCoder add-on library.
	
	Copyright (C) 1994 by Adam M. Oellermann
	Millenium Technologies

*/


local BarStr[6]
local BarCol[6]
local BarTex[6]
local StrSend := {}
local ColSend := {}
local TexSend := {}
local BMode := 1
local PrintMode := 1
local BHeight := 4
local Numb := .T.
local Strikes := 1
local Density := 3
local Loop
local LPI := 6

save screen
clear screen

/* 
This loop initializes arrays BarStr and BarCol 
*/
for Loop := 1 to 6
	BarStr[Loop] := "                                     "
	BarCol[Loop] := 0
	BarTex[Loop] := "                                     "
next Loop

/*
This loop sets up the Gets for BarStr and BarCol
*/
@ 2, 0 say "Barcode" color "W+/N"
@ 2, 40 say "Col" color "W+/N"
@ 2, 45 say "Text" color "W+/N"
for Loop := 1 to 6
	@ (Loop + 2), 0 get BarStr[Loop] picture "@!K"
	@ (Loop + 2), 40 get BarCol[Loop] picture "@!K 99"
	@ (Loop + 2), 45 get BarTex[Loop] picture "@K"
next Loop

/*
Next, input all the other parameters.
*/
@ 19, 5 say "Height:  " get BHeight picture "@!K 99"
@ 20, 5 say "Numbers: " get Numb picture "@!K Y"
@ 21, 5 say "Strikes: " get Strikes picture "@!K 9"
@ 22, 5 say "Density: " get Density picture "@!K 99"
@ 23, 5 say "LPI:     " get LPI picture "@!K 99"

read

/*
This loop basically creates new arrays from BarStr and BarCol, leaving out
those entries which don't contain strings to barcode.

StrSend and ColSend are the arrays which get shunted over into GenBar().

Note: this may not be the most elegant way of doing this, but - hey - it works
for me.
*/
Clear Screen

for Loop := 1 to 6
	if len(alltrim( BarStr[Loop] )) != 0
		aadd(StrSend, BarStr[Loop])
		aadd(ColSend, BarCol[Loop])
		aadd(TexSend, BarTex[Loop])
	EndIf
next Loop

@ 10, 20 clear to 19, 60
@ 9, 19 to 20, 61 double color "W+/N"

/*
Now, choose which type of barcode to use, and what printer driver.
*/
@ 10, 22 say "Select symbology:" color "W+/N"
BMode := aChoice(12, 22, 19, 60, {"Code 39", "EAN-13", "EAN-8", "UPC-A", "UPC-E", "Interleaved 2-of-5", "Codabar", "Code 93"})
PrintMode := alert("Which printer type?", {"DeskJet", "Dot Matrix"})

/*
The following line actually produces the barcode. The rest of the program is
just setting up parameters for this function call.
*/
fArray := GenBar(StrSend, ColSend, TexSend, PrintMode, BMode, BHeight, Numb, Strikes, Density, LPI)
Answer := GenStr(StrSend, ColSend, TexSend, PrintMode, BMode, Strikes, Density, LPI)

set printer to LPT1
set device to printer
setprc(0, 0)
for Loop := 1 to len(fArray)
	@ 0, 0 say fArray[Loop]
next Loop

restore screen
