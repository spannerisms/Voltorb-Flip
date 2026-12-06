;===================================================================================================

SRAMBASE = $B16000

;===================================================================================================

allocate $7E0000 :: $0100
	SCRATCH :: 16
	SAFESCRATCH :: 4
	NMISCRATCH :: 4

	NMIWAIT :: 2
	FRAME :: 2

	; NMI vectors
	NMIVX :: 2
	NMIVSC :: 2

	; NMI Queues
	INIDQ :: 1

	TMQ :: 1
	TSQ :: 1

	BG1SCQ :: 1
	BG2SCQ :: 1

	BG1HOFF :: 2
	BG1VOFF :: 2
	BG2HOFF :: 2
	BG2VOFF :: 2
	BG3HOFF :: 2
	BG3VOFF :: 2

	CGWSELQ :: 1
	CGADSUBQ :: 1
	FIXCOL :: 2

	; Controller data
	; JOYA: BYsSUDLR
	; JOYB: AXlr
	JOY1:
	JOY1B :: 1
	JOY1A :: 1

	JOY1NEW:
	JOY1BNEW :: 1
	JOY1ANEW :: 1

	LEVEL :: 1

	; number of 2s/3s left to find
	GOODLEFT :: 2
	VOLTORBS :: 2

	FLIPPED :: 1
	GREAT :: 1

	COINS :: 2
	COINSDISP :: 2
	CURSOR :: 1
	CURX :: 1
	CURY :: 1
	CURTILE :: 1
	CURPROP :: 1
	CURSX :: 1

	MEMOING :: 1

	SEEDX :: 2
	SEEDY :: 2
	SEEDZ :: 2

	VWFL :: 2 ; letter
	VWFD :: 2 ; pixel count for drawing
	VWFP :: 2 ; pixel count for next letter
	VWFX :: 2 ; index into buffer
	VWFS :: 2 ; amount to shift
	VWFM :: 2 ; mask for letters
	VWFV :: 2 ; VRAM target

	VWF1A :: 2 ; letters we shift
	VWF1B :: 2 ; letters we shift
	VWF2A :: 2 ; letters we shift
	VWF2B :: 2 ; letters we shift
	VWFMSA :: 2 ; mask for letters after shifting
	VWFMSB :: 2 ; mask for letters after shifting

	DPEND:

;===================================================================================================

allocate * :: $0700
	; u... tttt
	;   u - update during nmi
	;   t - tile to show
	TILEDISP :: 25

	; u... nnnn
	;   u - update during nmi
	;   n - notes
	TILEMEMO :: 25

	; s... ..vv
	;   s - show
	;   v - value
	TILEVAL :: 25

	; .vvv ssss
	;   s - row total
	;   v - voltorb count
	HINTSR :: 5

	; .vvv ssss
	;   s - column total
	;   v - voltorb count
	HINTSC :: 5

	ROWFLIPS :: 5
	COLFLIPS :: 5

	COINCHARS0 :: 16
	COINCHARS1 :: 16
	COINCHARS2 :: 16

	skip 8

	EXPLSX :: 2

	EXPLOSIONOAM :: 16

	DUMB :: 8

	BCDNUMS :: 16

	TOTALTILESA :: 32
	TOTALTILESB :: 32

	BRDUPDATEX :: 2

;---------------------------------------------------------------------------------------------------

allocate $7E0800 :: $80
	SMIRROR:

	CKSM1 :: 2
	CKSM2 :: 2

	BBBB :: 4

	; coins	won
	WINNINGS :: 8

	; games played ever
	GAMES :: 8

	; games won
	WINS :: 8

	; games lost
	LOST :: 8

	; games quit
	QUIT :: 8

	; tiles of X type flipped
	FLIPPED1 :: 8
	FLIPPED2 :: 8
	FLIPPED3 :: 8

	; longest win streak
	STREAK :: 8

	; coins lost to voltorb
	COINSLOST :: 8

	; not sure yet
	MAXLEVEL :: 1

	RISKYMOVES :: 8

	FULLCLEARS :: 8

;===================================================================================================

allocate * :: $80
	CURSTREAK :: 8

;---------------------------------------------------------------------------------------------------

allocate $7E0B00 :: $0500
	VWFB1 :: $1A0 ; VFW character buffer
	VWFB2 :: $1A0

allocate $7E1000 :: $0C00
	PAUSEMAP :: $0800
	HINTSBUFFER :: $0100

;===================================================================================================

NMIVTop = $7E1EFE

;===================================================================================================

allocate $7E2000
	BOARDUPDATES :: $1000


endallocate
