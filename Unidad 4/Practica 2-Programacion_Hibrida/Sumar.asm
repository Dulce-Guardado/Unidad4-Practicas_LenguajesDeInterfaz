; Práctica 2 - Unidad 4: Programación híbrida (Módulo Ensamblador)
; Guardado Pérez Dulce María
; Horario: 08:00-9:00AM

INCLUDE Irvine32.inc
option casemap:none

.data

.code
Sumar PROC PUBLIC primero:SDWORD, segundo:SDWORD
    mov eax, primero        ; Carga el primer parámetro recibido desde C en EAX
    add eax, segundo        ; Suma el segundo parámetro; el valor de retorno queda en EAX
    ret                     ; Retorna a C y limpia los 8 bytes de parámetros (STDCALL)
Sumar ENDP

END