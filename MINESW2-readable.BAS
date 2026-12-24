10 WIDTH 20,4,1 : DEFINT A-Z : OPTION BASE 0 : DIM MAP(131),SHD(80),ST(80)
20 POKE &H7E,&H80 'activate Memory access
30 M=PEEK(&H270)*256+PEEK(&H271) 'read Mem address of ScreenBuffer
40 LOCATE 3,1,0 : PRINT "Minesweeper";: GOSUB840
50 CLS : PRINT "   Controls" : PRINT "        ";CHR$(155);"W"
60 PRINT "   <-A  ";CHR$(156);"S  D->"
70 PRINT "   please wait...";
80 A=VAL(RIGHT$(TIME$,2)) : RANDOMIZE A
90 FOR L = 1 TO 8 '8 levels
100 FOR I=0 TO 131: MAP(I)=32: NEXT I 'empty 22x6 border MAP
110 FOR I=0 TO 79 : SHD(I)=0 : NEXT I 'empty shadow MAP
120 FOR I=1 TO 10+L 'number of mines
130 GOSUB 740 'search a free place (F) in inner 20x4 area
140 MAP(F)=42 'place mine
150 N=F-23:GOSUB 790 : N=F-22:GOSUB 790 : N=F-21:GOSUB 790
160 N=F-1 :GOSUB 790 :                    N=F+1 :GOSUB 790
170 N=F+21:GOSUB 790 : N=F+22:GOSUB 790 : N=F+23:GOSUB 790
180 NEXT I
190 GOSUB 740 : MAP(F)=150 'place treasure in inner 20x4 area
200 A=23:B=0:FOR I = 1 TO 4:FOR J = 1 TO 20 ' shrink MAP from 22x6 to 20x4
210 MAP(B)=MAP(A)
220 A=A+1:B=B+1
230 NEXT J : A=A+2 : NEXT I
240 CLS : PRINT "checking Level..."
250 P=INT(RND*80) : IF MAP(P)<>32 THEN 250 'search free place for player
260 ' Check path from Start (P) to Treasure (150)
270 SP=0 : ST(0)=P : SHD(P)=1 : OK=0 'init stack with start position
280 IF SP<0 THEN 370 'if stack is empty, no path was found
290 C=ST(SP) : SP=SP-1 'pop current cell from stack
300 IF MAP(C)=150 THEN OK=1 : GOTO 380 'treasure reached!
310 X=C MOD 20 : Y=C \ 20 'calculate X (0-19) and Y (0-3) coordinates
320 IF X>0 THEN N=C-1 : GOSUB 770 'check Left
330 IF X<19 THEN N=C+1 : GOSUB 770 'check Right
340 IF Y>0 THEN N=C-20 : GOSUB 770 'check Up
350 IF Y<3 THEN N=C+20 : GOSUB 770 'check Down
360 GOTO 280
370 IF OK=0 THEN PRINT "recreating Level...": GOTO 100
380 FOR I=0 TO 79 : POKE M+I,140 : NEXT I 'cover screen
390 'FOR I=0 TO 79 : POKE M+I,MAP(I) : NEXT I 'uncover level for debug
400 POKE M+P,154 : LOCATE 0,0,0 'place player
410 A=0:A$=""  'play level
420 A$=INKEY$
430 IF A$="" THEN 420
440 IF A$="D" THEN A=1
450 IF A$="A" THEN A=2
460 IF A$="W" THEN A=3
470 IF A$="S" THEN A=4
480 IF A$="O" THEN 620
490 IF A=0 THEN SOUND 1,1 : GOTO 410
500 POKE M+P,MAP(P)
510 ON A GOSUB 660,680,700,720
520 POKE M+P,154 : LOCATE 0,0,0
530 IF MAP(P) = 150 THEN POKE M+P,MAP(P) : LOCATE 0,0,0 : GOSUB 830 : S=S+1 : GOTO 560 'trasure found
540 IF MAP(P) = 42  THEN POKE M+P,MAP(P) : LOCATE 0,0,0 : GOSUB 820 : GOTO 560 'mine found
550 GOTO 410
560 FOR P=0 TO 79  'show all mines after level end
570 IF MAP(P) = 42 THEN POKE M+P,MAP(P) : LOCATE 0,0,0
580 IF MAP(P) = 150 THEN POKE M+P,MAP(P) : LOCATE 0,0,0
590 NEXT P
600 A$=INKEY$ : A$=INKEY$ : A$=INKEY$ : A$=INKEY$  'remove key pressed
610 NEXT L  'next level
620 CLS:PRINT STRING$(S,150);: 'score treasures
630 PRINT STRING$(L-1-S,42)  'score mines
640 GOSUB 840
650 END
660 IF P MOD 20<19 THEN P=P+1 ELSE SOUND 1,1
670 RETURN
680 IF P MOD 20>0 THEN P=P-1 ELSE SOUND 1,1
690 RETURN
700 IF P>19 THEN P=P-20 ELSE SOUND 1,1
710 RETURN
720 IF P<60 THEN P=P+20 ELSE SOUND 1,1
730 RETURN
740 X=INT(RND*20)+1 : Y=INT(RND*4)+1 : F=Y*22+X 'SUB search free place in 22x6
750 IF MAP(F)=42 THEN 740
760 RETURN
770 IF MAP(N)<>42 AND SHD(N)=0 THEN SHD(N)=1 : SP=SP+1 : ST(SP)=N 'SUB push stack
780 RETURN
790 IF MAP(N)=32 THEN MAP(N)=49 : RETURN 'set 1 if empty
800 IF MAP(N)>48 THEN MAP(N)=MAP(N)+1 'increment digit
810 RETURN
820 FOR J=56 TO 51 STEP-1 :: SOUND J,1 : SOUND 51,1:SOUND56,1:NEXTJ:RETURN 'mine sound
830 FOR J=56 TO 1 STEP-4 :: SOUND J,1:SOUND J+1,1 : NEXT J : RETURN 'treasuer sound
840 FOR I=1 TO 56 : J=I^2-56*(I^2\56) : SOUND J,1 : NEXT I : RETURN 'titel sound