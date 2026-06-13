INCLUDE Irvine32.inc

.data

titulo BYTE "========================================",0dh,0ah
       BYTE "      SISTEMA DE VENTA DE BOLETOS",0dh,0ah
       BYTE "            CINE CINEMAX",0dh,0ah
       BYTE "========================================",0dh,0ah,0

msgAdultos BYTE 0dh,0ah,"Cantidad de boletos para Adultos: ",0
msgNinos BYTE "Cantidad de boletos para Ninos: ",0
msgEst BYTE "Cantidad de boletos para Estudiantes: ",0
msgDinero BYTE "Dinero recibido: $",0

msgSubtotal BYTE 0dh,0ah,"Subtotal: $",0
msgDescuento BYTE 0dh,0ah,"Descuento aplicado: $",0
msgTotal BYTE 0dh,0ah,"Total a pagar: $",0
msgCambio BYTE 0dh,0ah,"Cambio: $",0

msgPromo BYTE 0dh,0ah,"*** PROMOCION APLICADA (10%) ***",0
msgNoPromo BYTE 0dh,0ah,"*** NO APLICA DESCUENTO ***",0

msgContinuar BYTE 0dh,0ah
             BYTE "Desea registrar otra venta?",0dh,0ah
             BYTE "1 = Si",0dh,0ah
             BYTE "0 = No",0dh,0ah
             BYTE "Opcion: ",0

adultos DWORD ?
ninos DWORD ?
estudiantes DWORD ?

subtotal DWORD ?
descuento DWORD ?
total DWORD ?
cambio DWORD ?
dinero DWORD ?
totalBoletos DWORD ?

precioAdulto DWORD 100
precioNino DWORD 70
precioEst DWORD 80

opcion DWORD ?

.code

main PROC

Inicio:

    call Clrscr

    mov edx, OFFSET titulo
    call WriteString

    ;-------------------------
    ; Adultos
    ;-------------------------
    mov edx, OFFSET msgAdultos
    call WriteString
    call ReadInt
    mov adultos,eax

    ;-------------------------
    ; Ninos
    ;-------------------------
    mov edx, OFFSET msgNinos
    call WriteString
    call ReadInt
    mov ninos,eax

    ;-------------------------
    ; Estudiantes
    ;-------------------------
    mov edx, OFFSET msgEst
    call WriteString
    call ReadInt
    mov estudiantes,eax

    ;-------------------------
    ; Total boletos
    ;-------------------------
    mov eax,adultos
    add eax,ninos
    add eax,estudiantes
    mov totalBoletos,eax

    ;-------------------------
    ; Subtotal Adultos
    ;-------------------------
    mov eax,adultos
    mov ebx,precioAdulto
    mul ebx
    mov subtotal,eax

    ;-------------------------
    ; Subtotal Ninos
    ;-------------------------
    mov eax,ninos
    mov ebx,precioNino
    mul ebx
    add subtotal,eax

    ;-------------------------
    ; Subtotal Estudiantes
    ;-------------------------
    mov eax,estudiantes
    mov ebx,precioEst
    mul ebx
    add subtotal,eax

    ;-------------------------
    ; Verificar descuento
    ;-------------------------
    mov descuento,0

    mov eax,totalBoletos
    cmp eax,10
    jg AplicarDescuento

    jmp SinDescuento

AplicarDescuento:

    mov eax,subtotal
    mov ebx,10
    mul ebx

    mov ebx,100
    div ebx

    mov descuento,eax

    mov edx,OFFSET msgPromo
    call WriteString

    jmp CalcularTotal

SinDescuento:

    mov edx,OFFSET msgNoPromo
    call WriteString

CalcularTotal:

    mov eax,subtotal
    sub eax,descuento
    mov total,eax

    ;-------------------------
    ; Dinero recibido
    ;-------------------------
    mov edx,OFFSET msgDinero
    call WriteString
    call ReadInt
    mov dinero,eax

    ;-------------------------
    ; Cambio
    ;-------------------------
    mov eax,dinero
    sub eax,total
    mov cambio,eax

    ;-------------------------
    ; Mostrar resultados
    ;-------------------------
    mov edx,OFFSET msgSubtotal
    call WriteString
    mov eax,subtotal
    call WriteDec

    mov edx,OFFSET msgDescuento
    call WriteString
    mov eax,descuento
    call WriteDec

    mov edx,OFFSET msgTotal
    call WriteString
    mov eax,total
    call WriteDec

    mov edx,OFFSET msgCambio
    call WriteString
    mov eax,cambio
    call WriteDec

    ;-------------------------
    ; Ciclo para otra venta
    ;-------------------------
    mov edx,OFFSET msgContinuar
    call WriteString
    call ReadInt

    mov opcion,eax

    cmp opcion,1
    je Inicio

    exit

main ENDP

END main