nata segment 'code'
assume cs:nata
org 100h
begin: jmp main

Computers DB 30,'Apple       '
          DB 50,'Dell        '
          DB 70,'HP          '
          DB 25,'Lenovo      '
          DB 90,'Asus        '
          DB 60,'Acer        '
          DB 40,'Samsung     '
          DB 80,'MSI         '
          DB 55,'Toshiba     '
          DB 45,'Sony        '
Rezult    DB 12 Dup(?),'$'
Buf       DB 3,3 Dup(?)
Price     DB ?
Mes       DB 'Марки с такой ценой нет!$'
Eter      DB 10,13,'$'
Podskaz   DB 'Введите цену компьютера: $'

main proc near
mov ah,09
lea dx,podskaz
int 21h

mov ah,0ah
lea dx,Buf
int 21h

mov bl,buf+2
sub bl,30h
mov al,10
imul bl
mov bl,buf+3
sub bl,30h
add al,bl
mov price,al

mov ah,09h
lea dx,eter
int 21h

cld
mov cx,130
lea di,computers
mov al,price
repne scasb
je @m2

mov ah,09h
lea dx,Mes
int 21h
jmp @m3

@m2:
cld
mov si,di
lea di,rezult
mov cl,12
rep movsb

mov ah,09h
lea dx,rezult
int 21h

@m3:
mov ah,08
int 21h
ret
main endp
nata ends

end begin
