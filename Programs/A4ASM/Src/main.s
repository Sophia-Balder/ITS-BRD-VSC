 Programm: Sieb des Eratosthenes (Primzahlen von 2 bis 1000)

 1. Datenbereich vorbereiten:
 - Ein Byte-Feld (Array) der Größe 1001 anlegen (Index 0 bis 1000).
 - Ein Feld für das Ergebnis anlegen (Speicher für die gefundenen Primzahlen).

// (Der Index (0 bis 1000) stellt direkt die jeweilige Zahl dar. So muss
 man die Zahlen selbst nicht extra abspeichern.
 - Als Inhalt speichern wir nur 1 (Primzahl) oder 0 (keine Primzahl).
 Deswegen schreiben wir 1 Byte pro Zahl, weil das viel Arbeitsspeicher spart.)

 2. Teilfunktion "Sieb":
 - Alle Elemente von Index 2 bis 1000 zunächst als "ist Primzahl" (z.B. 1) markieren.
 - Schleife für Zahl i von 2 bis 1000:
 - Prüfen, ob i noch als Primzahl markiert ist.
 - Falls ja: Alle Vielfachen ab i*i bis 1000 als "keine Primzahl" (0) markieren.

//(Warum erst bei i * i (z.B. bei 5 erst ab 25)?
  Alle kleineren Vielfachen davor (wie 2*5=10 oder 3*5=15) wurden schon
 vorher gestrichen, als wir die 2er- und 3er-Reihe durchgegangen sind.)


 3. Teilfunktion "Abspeichern":
 - Das gesiebte Feld von Index 2 bis 1000 durchlaufen.
 - Immer wenn an Index i eine 1 steht, den Index-Wert i in das Ergebnisfeld schreiben.

//(so haben wir am Ende alle Primzahlen von 2 bis 1000 im Ergebnisfeld gespeichert
Warum?
Im Sieb stehen nur 0en und 1en durcheinander.
 Durch das Abspeichern sammeln wir alle Primzahlen 
hintereinander in eine eigene Liste.)