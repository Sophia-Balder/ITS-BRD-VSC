.syntax unified
    .cpu cortex-m4
    .thumb

    .data
sieb: .space 1001

    .text
    .global main

main:
    ldr r0, =sieb
    mov r1, #2
    mov r2, #1
    mov r3, #1000

beginFor_1:
    cmp r1, r3
    bgt endFor_1

    strb r2, [r0, r1]
    add r1, r1, #1
    b beginFor_1

endFor_1:
    mov r1, #2
    mov r4, #0

beginFor_2:
    cmp r1, r3
    bgt endFor_2

    ldrb r5, [r0, r1]
    cmp r5, #1
    bne endIf_1

    mul r6, r1, r1

beginWhile_1:
    cmp r6, r3
    bgt endWhile_1

    strb r4, [r0, r6]
    add r6, r6, r1
    b beginWhile_1

endWhile_1:
endIf_1:
    add r1, r1, #1
    b beginFor_2

endFor_2:

end:
    b end








README!!

// 2. Teilfunktion: Sieb
r0 = Adresse von sieb
r1 = 2 (Zähler i)
r3 = 1000  (die Obergrenze)
r4 = 0 (Wert für "gestrichen")

beginFor_2:
    vergleiche r1 mit r3 (cmp)
    wenn r1 > r3 -> springe zu endFor_2 (bgt)

    lädt byte aus sieb[r1] in r5 (ldrb)
    vergleicht r5 mit 1 (cmp)
    wenn r5 != 1 -> springt zu endIf_1 (bne)

    r6 = r1 * r1 (mul, Startwert für Vielfaches)

beginWhile_1:
    vergleicht r6 mit r3 (cmp)
    wenn r6 > r3 -> springt zu endWhile_1 (bgt)

    speicheret r4 (0) in sieb[r6] (strb)
    r6 = r6 + r1 (add)
    springt zu beginWhile_1 (b)

endWhile_1:
endIf_1:
    r1 = r1 + 1 (add)
    springt zu beginFor_2 (b)

endFor_2:













.syntax unified
    .cpu cortex-m4
    .thumb

    .data
    // reservieren Platz für 1001 Bytes im Speicher.
    // Jeder Byte steht für eine Zahl von 0 bis 1000.

sieb: .space 1001

    .text
    .global main

main:
    // schreiben in jedes byte von 2 bis 1000 eine 1.
    // 1 bedeutet: ist eine Primzahl!

    ldr r0, =sieb // r0 merkt sich die Start-Adresse unserer Kästchen-Reihe
    mov r1, #2 // r1 ist unser Zähler i. Wir starten bei der Zahl 2
    mov r2, #1 // r2 hält die Zahl 1 bereit zum Reinschreiben
    mov r3, #1000 // r3 ist unsere Obergrenze von 1000

beginFor_1:
    cmp r1, r3 // wird Verglichen: Ist unser Zähler i (r1) schon größer als 1000 (r3)?
    bgt endFor_1 // falls JA (bgt = Branch if Greater Than), springe aus der Schleife raus!

    strb r2, [r0, r1] // Schreibe die 1 (aus r2) in das byte an der Stelle i (r0 + r1)
    add r1, r1, #1 // Erhöhe unseren Zähler i um 1 (i = i + 1)
    b beginFor_1 // gehe zurück zum Anfang der Schleife

endFor_1:

    mov r1, #2 // Wir setzen den Zähler i wieder auf 2 zurück
    mov r4, #0 // r4 hält die Zahl 0 bereit (0 bedeutet: wegstrechen/ Keine Primzahl

beginFor_2:
    cmp r1, r3 // Ist i (r1) größer als 1000 (r3)?
    bgt endFor_2 // falls JA, ist man fertig! Springe an das Ende.

    // Jetzt wird geprüft ob die Zahl i überhaupt noch eine Primzahl ist
    ldrb r5, [r0, r1] // Schaue in byte Nummer i und lade den Wert in r5
    cmp r5, #1 // Steht da eine 1 drin?
    bne endIf_1 // Wenn NICHT 1 (bne = Branch if Not Equal), überspringe das Streichen!

    // Wenn wir hier ankommen, ist i eine Primzahl. es werden ihre Vielfachen weggestrichen.
    mul r6, r1, r1 // r6 ist "vielfaches". Wir starten bei i * i 

beginWhile_1:
    cmp r6, r3 // Ist "vielfaches" (r6) größer als 1000 (r3)?
    bgt endWhile_1 // Wenn JA, erreichen wir damit die Grenze -> raus aus der inneren Schleife!

    strb r4, [r0, r6] // Schreibt eine 0 (aus r4) in das byte "vielfaches" ( durchstreichen!)
    add r6, r6, r1 // Rechnet das nächste Vielfache aus: vielfaches = vielfaches + i
    b beginWhile_1 // Springt zurück nach oben, um die inneren Schleife zu prüfen

endWhile_1:
endIf_1:
    add r1, r1, #1 // Nächste Zahl prüfen: i = i + 1
    b beginFor_2 // Springt zurück zum Anfang der äußeren Schleife

endFor_2:

end:
    b end // Endlosschleife. wird geschrieben damit das program sauber beendet