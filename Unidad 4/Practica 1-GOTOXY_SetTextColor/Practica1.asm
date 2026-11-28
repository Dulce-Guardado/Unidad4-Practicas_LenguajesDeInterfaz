; Práctica 1 - Unidad 4: Posicionamiento del cursor y cambio de colores en consola
; Guardado Pérez Dulce María
; Horario: 08:00-09:00AM

INCLUDE Irvine32.inc

.data
    aviso        BYTE "Presiona una tecla para avanzar. ", 0
    textoInicial BYTE "ABCD", 0
    reemplazo    BYTE "XY", 0

.code
main PROC
    ; Manipulación de color de consola (fondo rojo) y texto (azul)
    mov eax, blue + (red * 16)
    call SetTextColor
    call Clrscr

    ; Mostrar aviso inicial y esperar tecla
    mov edx, OFFSET aviso
    call WriteString
    call ReadChar

    ; Posicionar el cursor en columna 64, fila 2 e imprimir "ABCD"
    mov dl, 64
    mov dh, 2
    call Gotoxy

    mov edx, OFFSET textoInicial
    call WriteString
    call ReadChar

    ; Modificar el texto "XY" dentro de "ABCD" (columna 65, fila 2 -> muestra "AXYD")
    mov dl, 65
    mov dh, 2
    call Gotoxy

    mov edx, OFFSET reemplazo
    call WriteString
    call ReadChar

    exit
main ENDP
END main