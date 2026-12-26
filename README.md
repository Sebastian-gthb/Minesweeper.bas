# Minesweeper.bas - Minesweeper Clone for Epson HX-20
This is a Epson HX-20 version of the game Minesweeper writen in Microsoft Basic. The program code is optimized for size and has been greatly reduced and is difficult to read. I added an better to read version with comments (MINESW2-readable.bas).

This version has the following features:
* full screen (use the hole 20x4 character screen without borders)
* random generated levels
* place the start point not next to a mine (less frustration factor for the first step) 
* a check that the level is playable
* use W-A-S-D as cursor keys instand of the confusing cursor keys of the HX-20
* a key to exit the program (A very simple function, but not common in all programs.)
* an instruction screen to describe the controls

The controls are:

* W = walk up
* S = walk down
* A = walk left
* D = walk right
* O = exit programm (off)

The level has a size of 20x4 characters. The aim of the game is to find the treasure, without trap on a mine. You move a player left/right or up/down. The first level starts with 8 mines. If one or more mines around a field, the field shows a number of the mines around this field. No number means there is no mine around this field. On each level is on mine more in the game. After 8 levels the game is finished and you get an overview how many level you finde the trasure and how many level you trap on a mine.
A Mine has the star (*) symbol. The treasure has the telephon symbol.

In game screenshot (playing the level):

<img width="640" height="413" alt="MINESW2-01" src="https://github.com/user-attachments/assets/a74d134f-cbfd-4827-b098-49cfb56719a0" />

Screenshot after level end (in this case trap on a mine):

<img width="640" height="314" alt="MINESW2-02" src="https://github.com/user-attachments/assets/6f37d6b5-3325-4790-b750-ce1a74f1dbea" />

I have found a Minesweeper clone for Epson HX-20 in Basic an recreate the game to optimize it. So this file is called MINESW2.BAS for the enhanced version of the game for the Epson HX-20.
