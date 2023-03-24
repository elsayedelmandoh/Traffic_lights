; controlling external device with 8086 microprocessor.
; realistic test for c:\emu8086\devices\Traffic_Lights.exe

#start=Traffic_Lights.exe#

name "traffic"

; all signals is 16 bits
; 0 1 2 3 4 5 6 7 8 9 A B and 4 bits are 0 or empty
; every signal is 3 bits 
mov ax, all_red  ; make all traffic lights are red
out 4, ax ; this software run on port 4 in microprocessor (default)
; in  => send mn port to system 
; out => send mn system to port      
; run ax or dx

; make calcu in bits of traffic lights
; from south to west => againt clockwise
; red sign is in low bit
; green sign in high bit
mov si, offset situation
next:
mov ax, [si]
out 4, ax                                             
                                            
; wait 5 seconds with assembly is (5 million microseconds) 
mov     cx, 4Ch    ;    004C4B40h = 5,000,000
mov     dx, 4B40h
mov     ah, 86h  ; for delay
int     15h


add si, 2 ; next situation
cmp si, sit_end
jb  next
mov si, offset situation
jmp next


; Four directions        FEDC_BA98_7654_3210
situation        dw      0000_0011_0000_1100b
s1               dw      0000_0110_1001_1010b
s2               dw      0000_1000_0110_0001b
s3               dw      0000_1000_0110_0001b
s4               dw      0000_0100_1101_0011b
sit_end = $


all_red          equ     0000_0010_0100_1001b

 

