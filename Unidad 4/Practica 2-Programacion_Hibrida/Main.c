/* Práctica 2 - Unidad 4: Programación híbrida (Módulo C) 
Guardado Pérez Dulce María 
Horario: 08:00-9:00AM*/

#include <stdio.h>

int __stdcall Sumar(int primero, int segundo);

int main(void)
{
    int primero = 20;
    int segundo = 13;
    int resultado = Sumar(primero, segundo);

    printf("Resultado: %d\n", resultado);
    return 0;
}