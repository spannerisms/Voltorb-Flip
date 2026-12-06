org $808000

incsrc "ram.asm"

encoder Text = "charmap.txt"
encoder Stats = "fixedwidthmap.txt"

encoder Text

org $C10000
incbin [TileGraphics]   "background.4bpp"
incbin [SpriteGraphics] "sprites.4bpp"
incbin [BG3Graphics]    "bg3.2bpp"

org $808000
incsrc "bank00.asm"
incsrc "nmi.asm"
incsrc "pause.asm"
incsrc "text.asm"
incsrc "game.asm"
incsrc "animation.asm"

print "Code end: ", pc