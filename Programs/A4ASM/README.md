// 1. Initialisierung
byte sieb[1001]
für i = 2 bis 1000:
    sieb[i] = 1   // 1 bedeutet: vorerst als Primzahl angenommen

// 2. Teilfunktion: Sieb
für i = 2 bis 1000:
    wenn sieb[i] == 1 dann:
        vielfaches = i * i
        solange vielfaches <= 1000:
            sieb[vielfaches] = 0   // 0 bedeutet: gestrichen (keine Primzahl)
            vielfaches = vielfaches + i

// 3. Teilfunktion: Abspeichern
int primzahlen[200]
anzahl = 0
für i = 2 bis 1000:
    wenn sieb[i] == 1 dann:
        primzahlen[anzahl] = i
        anzahl = anzahl + 1