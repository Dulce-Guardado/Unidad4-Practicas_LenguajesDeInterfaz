; Práctica 3 - Unidad 4: Consulta de unidades de almacenamiento y detección de nueva unidad
; Guardado Pérez Dulce María
; Horario: 08:00-09:00AM

INCLUDE Irvine32.inc

GetLogicalDrives PROTO STDCALL

.data
    titulo   BYTE "UNIDADES DISPONIBLES:", 0
    aviso    BYTE "CONECTE O RETIRE LA USB Y PRESIONE UNA TECLA PARA ACTUALIZAR...", 0
    salida   BYTE "PRESIONE ESC PARA TERMINAR.", 0
    msgError BYTE "ERROR AL LEER LAS UNIDADES DISPONIBLES.", 0
    unidad   BYTE "A:\", 0
    mascara  DWORD ?

.code
main PROC
Actualizar:
    call Clrscr
    mov edx, OFFSET titulo
    call WriteString
    call Crlf
    call Crlf

    INVOKE GetLogicalDrives         ; Devuelve en EAX una máscara de bits con las unidades activas
    cmp eax, 0
    je ErrorLectura

    mov mascara, eax
    mov unidad, 'A'

Revisar:
    test mascara, 1                 ; Verifica si el bit 0 (unidad actual) está activo
    jz Siguiente
    mov edx, OFFSET unidad
    call WriteString
    call Crlf

Siguiente:
    shr mascara, 1                  ; Desplaza 1 bit a la derecha para evaluar la siguiente letra
    inc unidad                      ; Avanza de 'A' hacia 'Z'
    cmp unidad, 'Z'
    jbe Revisar

Esperar:
    call Crlf
    mov edx, OFFSET aviso
    call WriteString
    call Crlf
    mov edx, OFFSET salida
    call WriteString
    call Crlf

    call ReadChar                   ; Espera una tecla (el código ASCII queda en AL)
    cmp al, 27                      ; 27 = tecla ESC
    je Salir
    jmp Actualizar

ErrorLectura:
    mov edx, OFFSET msgError
    call WriteString
    call Crlf

Salir:
    exit
main ENDP
END main