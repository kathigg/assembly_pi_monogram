.global _start
.text
_start:


stp x29, x30, [sp, #-16]!
mov x29, sp
#open frame buffer and validate 
bl openfb
cmp x0, #0
blt _start_exit
mov x8, x0

# get the color blue and store it in x6
mov x0, #0
mov x1, #0
mov x2, #31
bl getColor
mov x6, x0
mov x2, x6

# set pixel 4, 7 to the blue color stored in x6
mov x2, x6
mov x0, #4
mov x1, #7
bl setPixel

# set pixel 7,0 to the blue color stored in x6
mov x2, x6
mov x0, #0
mov x1, #7
bl setPixel

# set pixel 7,1 to blue
mov x2, x6
mov x0, #1
mov x1, #7
bl setPixel

# set pixel 7,2 to blue
mov x2, x6
mov x0, #2
mov x1, #7	
bl setPixel

# set pixel 7,3 to blue
mov x0, #3
mov x1, #7
bl setPixel

# set pixel 7, 4 to blue
mov x0, #4
mov x1, #7
bl setPixel

# set pixel 7,5 to blue
mov x0, #5
mov x1, #7
bl setPixel

# set pixel 6,2 to blue
mov x0, #2
mov x1, #6
bl setPixel

# set pixel 5,1 to blue 
mov x0, #1
mov x1, #5
bl setPixel

# set pixel 4, 0 to blue
mov x0, #0
mov x1, #4
bl setPixel

# set pixel 5,3 to blue
mov x0, #3
mov x1, #5
bl setPixel

# set pixel 4,4 to blue
mov x0, #4
mov x1, #4
bl setPixel

# set pixel 3,5 to blue
mov x0, #5
mov x1, #3
bl setPixel

bl sleep_30s

bl clear

bl sleep_30s

mov x0, #15
mov x1, #15
mov x2, #15
bl getColor
mov x6, x0
mov x2, x6

# set pixel 7,0
mov x2, x6
mov x0, #0
mov x1, #7
bl setPixel

#set pixel 7,1
mov x0, #1
mov x1, #7
bl setPixel

# set pixel 7,2
mov x0, #2
mov x1, #7
bl setPixel

#set pixel 7,3
mov x0, #3
mov x1, #7
bl setPixel

#set pixel 7,4
mov x0, #4
mov x1, #7
bl setPixel

#set pixel 5,0
mov x0, #0
mov x1, #5
bl setPixel


#set pixel 5,1
mov x0, #1
mov x1, #5
bl setPixel

#set pixel 5, 2
mov x0, #2
mov x1, #5
bl setPixel


#set pixel 5, 3
mov x0, #3
mov x1, #5
bl setPixel



#set pixel 5, 4
mov x0, #4
mov x1, #5
bl setPixel

# set pixel 6,2
mov x0, #2
mov x1, #6
bl setPixel


bl closefb

ldp x29, x30, [sp], #16
b _start_exit

#aka pause
sleep_30s:
sub sp, sp, #16
    mov x1, #1
str x1, [sp]
mov x1, #0
str x1, [sp, #8]
mov x0, sp
mov x1, #0
mov x8, #101
svc #0
add sp, sp, #16
ret

clear:
stp x29, x30, [sp, #-16]!
mov x29, sp
	#open frame buffer 0 
	mov x0,#0
	cmp x0,#0

	#get the color black and store it in x2
	mov x8,x0
	mov x0,#0
	mov x1,#0
	mov x2,#0	
	bl getColor
	mov x2,x0

	mov x13,#7
	#Nested for loops
.start_begin_outer_loop:
	cmp x13,#0
	b.lt .exit

	mov x12,#7
.start_begin_inner_loop:
	cmp x12,#0
	b.lt .start_exit_inner_loop

	#set pixel
	mov x0,x13
	mov x1,x12
	bl setPixel
	sub x12,x12,#1
	b .start_begin_inner_loop
.start_exit_inner_loop:
	sub x13,x13,#1
	b .start_begin_outer_loop
.exit:
ldp x29, x30, [sp], #16
ret

_start_exit:
# clean exit
bl sleep_30s
bl clear 
mov x8, #94
svc #0
