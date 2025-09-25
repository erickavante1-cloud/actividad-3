// === Archivo: test_parpadeo_v2.s ===
// Desc: Programa simple para hacer parpadear un LED en PA0
// Autor: [Tu Nombre o Iniciales]
// Fecha: 24/09/2025

.thumb
.global main

// --- Definiciones de Hardware ---
.equ ADDR_RCC,   0x40021000
.equ ADDR_GPIOA, 0x40010800

.equ REG_RCC_APB2ENR, ADDR_RCC + 0x18
.equ REG_GPIOA_CRL,   ADDR_GPIOA + 0x00
.equ REG_GPIOA_ODR,   ADDR_GPIOA + 0x0C

.section .text
main:
    // 1. Activar el reloj para el puerto GPIOA
    ldr r5, =REG_RCC_APB2ENR
    ldr r6, [r5]
    orr r6, #4          // Habilitar bit 2 (IOPAEN)
    str r6, [r5]

    // 2. Configurar el pin PA0 como salida de 50MHz
    ldr r5, =REG_GPIOA_CRL
    ldr r6, [r5]
    bic r6, #0xF        // Limpiar los 4 bits de configuración de PA0
    orr r6, #3          // Establecer a 0011: Salida push-pull, 50MHz
    str r6, [r5]

bucle_infinito:
    // 3. Poner PA0 en alto (encender LED)
    ldr r5, =REG_GPIOA_ODR
    ldr r6, [r5]
    orr r6, #1
    str r6, [r5]
    bl pausa_corta

    // 4. Poner PA0 en bajo (apagar LED)
    ldr r5, =REG_GPIOA_ODR
    ldr r6, [r5]
    bic r6, #1
    str r6, [r5]
    bl pausa_corta

    b bucle_infinito

// --- Subrutina de Retraso ---
// Genera una pausa para que el parpadeo sea visible
pausa_corta:
    ldr r3, =800000 // Puedes cambiar este valor para alterar la velocidad
bucle_pausa:
    subs r3, #1
    bne bucle_pausa
    bx lr               // Regresar de la subrutina

.end// === Archivo: test_parpadeo_v2.s ===
// Desc: Programa simple para hacer parpadear un LED en PA0
// Autor: [Tu Nombre o Iniciales]
// Fecha: 24/09/2025

.thumb
.global main

// --- Definiciones de Hardware ---
.equ ADDR_RCC,   0x40021000
.equ ADDR_GPIOA, 0x40010800

.equ REG_RCC_APB2ENR, ADDR_RCC + 0x18
.equ REG_GPIOA_CRL,   ADDR_GPIOA + 0x00
.equ REG_GPIOA_ODR,   ADDR_GPIOA + 0x0C

.section .text
main:
    // 1. Activar el reloj para el puerto GPIOA
    ldr r5, =REG_RCC_APB2ENR
    ldr r6, [r5]
    orr r6, #4          // Habilitar bit 2 (IOPAEN)
    str r6, [r5]

    // 2. Configurar el pin PA0 como salida de 50MHz
    ldr r5, =REG_GPIOA_CRL
    ldr r6, [r5]
    bic r6, #0xF        // Limpiar los 4 bits de configuración de PA0
    orr r6, #3          // Establecer a 0011: Salida push-pull, 50MHz
    str r6, [r5]

bucle_infinito:
    // 3. Poner PA0 en alto (encender LED)
    ldr r5, =REG_GPIOA_ODR
    ldr r6, [r5]
    orr r6, #1
    str r6, [r5]
    bl pausa_corta

    // 4. Poner PA0 en bajo (apagar LED)
    ldr r5, =REG_GPIOA_ODR
    ldr r6, [r5]
    bic r6, #1
    str r6, [r5]
    bl pausa_corta

    b bucle_infinito

// --- Subrutina de Retraso ---
// Genera una pausa para que el parpadeo sea visible
pausa_corta:
    ldr r3, =800000 // Puedes cambiar este valor para alterar la velocidad
bucle_pausa:
    subs r3, #1
    bne bucle_pausa
    bx lr               // Regresar de la subrutina

.end