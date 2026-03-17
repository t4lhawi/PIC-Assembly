# Résumé des Instructions en Langage Assembleur (PIC16F877)

> Architecture **RISC midrange** — 35 instructions, 1 mot = 14 bits, registre de travail **W**.  
> Paramètre `d` : `0` = résultat dans **W**, `1` = résultat dans **f**. Paramètre `b` : numéro de bit (0–7).

---

## Transfert de Données

1. **MOVLW k**  
   Charge la constante `k` dans W.  
   ```assembly
   MOVLW 0x25     ; W = 0x25
   ```

2. **MOVWF f**  
   Transfère W vers le registre `f`.  
   ```assembly
   MOVWF PORTB    ; PORTB = W
   ```

3. **MOVF f,d**  
   Charge le registre `f` (d=0 → W, d=1 → f). Met Z à jour.  
   ```assembly
   MOVF PORTA, 0  ; W = PORTA
   MOVF TEMP, 1   ; Teste TEMP (met Z=1 si TEMP=0)
   ```

4. **CLRW**  
   Efface le registre W (W = 0). Met Z=1.  
   ```assembly
   CLRW           ; W = 0
   ```

5. **CLRF f**  
   Efface le registre `f` (f = 0). Met Z=1.  
   ```assembly
   CLRF PORTB     ; PORTB = 0x00
   ```

6. **SWAPF f,d**  
   Échange le nibble haut et le nibble bas de `f`.  
   ```assembly
   SWAPF TEMP, 0  ; W = nibbles de TEMP échangés
   ```

---

## Arithmétique

7. **ADDLW k**  
   Additionne la constante `k` à W. Affecte C, DC, Z.  
   ```assembly
   ADDLW 0x05     ; W = W + 5
   ```

8. **ADDWF f,d**  
   Additionne W et `f`. Affecte C, DC, Z.  
   ```assembly
   ADDWF COMPTEUR, 1  ; COMPTEUR = COMPTEUR + W
   ```

9. **SUBLW k**  
   Soustrait W de la constante k (W = k − W). Affecte C, DC, Z.  
   ```assembly
   SUBLW 0x10     ; W = 0x10 - W
   ```

10. **SUBWF f,d**  
    Soustrait W de `f` (d = f − W). Affecte C, DC, Z.  
    ```assembly
    SUBWF TOTAL, 1 ; TOTAL = TOTAL - W
    ```

11. **INCF f,d**  
    Incrémente `f` de 1. Affecte Z.  
    ```assembly
    INCF COMPTEUR, 1 ; COMPTEUR = COMPTEUR + 1
    ```

12. **DECF f,d**  
    Décrémente `f` de 1. Affecte Z.  
    ```assembly
    DECF COMPTEUR, 1 ; COMPTEUR = COMPTEUR - 1
    ```

13. **INCFSZ f,d**  
    Incrémente `f`, saute l'instruction suivante si résultat = 0.  
    ```assembly
    INCFSZ CPTR, 1 ; CPTR++, skip si CPTR = 0
    GOTO BOUCLE
    ```

14. **DECFSZ f,d**  
    Décrémente `f`, saute l'instruction suivante si résultat = 0.  
    ```assembly
    DECFSZ CPTR, 1 ; CPTR--, skip si CPTR = 0
    GOTO BOUCLE
    ```

---

## Logique

15. **ANDLW k**  
    ET logique entre W et la constante `k`.  
    ```assembly
    ANDLW 0x0F     ; W = W AND 0x0F  (garde nibble bas)
    ```

16. **ANDWF f,d**  
    ET logique entre W et `f`. Affecte Z.  
    ```assembly
    ANDWF PORTA, 0 ; W = W AND PORTA
    ```

17. **IORLW k**  
    OU inclusif entre W et la constante `k`. Affecte Z.  
    ```assembly
    IORLW 0x80     ; W = W OR 0x80  (met bit 7 à 1)
    ```

18. **IORWF f,d**  
    OU inclusif entre W et `f`. Affecte Z.  
    ```assembly
    IORWF FLAGS, 1 ; FLAGS = FLAGS OR W
    ```

19. **XORLW k**  
    OU exclusif entre W et la constante `k`. Affecte Z.  
    ```assembly
    XORLW 0xFF     ; W = NOT W  (complément via XOR)
    ```

20. **XORWF f,d**  
    OU exclusif entre W et `f`. Affecte Z.  
    ```assembly
    XORWF PORTB, 1 ; Inverse tous les bits de PORTB
    ```

21. **COMF f,d**  
    Complément à 1 de `f`. Affecte Z.  
    ```assembly
    COMF MASQUE, 0 ; W = NOT MASQUE
    ```

---

## Manipulation de Bits

22. **BCF f,b**  
    Met le bit `b` du registre `f` à **0**.  
    ```assembly
    BCF STATUS, C  ; Efface le Carry
    BCF PORTB, 3   ; Met RB3 à 0
    ```

23. **BSF f,b**  
    Met le bit `b` du registre `f` à **1**.  
    ```assembly
    BSF STATUS, RP0 ; Sélectionne la banque 1
    BSF PORTB, 0    ; Met RB0 à 1
    ```

24. **BTFSC f,b**  
    Teste le bit `b` de `f` — saute si = **0** (Bit Test, skip if Clear).  
    ```assembly
    BTFSC PORTA, 0  ; Skip si RA0 = 0
    GOTO ALLUME_LED ; Sinon aller à ALLUME_LED
    ```

25. **BTFSS f,b**  
    Teste le bit `b` de `f` — saute si = **1** (Bit Test, skip if Set).  
    ```assembly
    BTFSS INTCON, GIE ; Skip si interruptions activées
    GOTO PAS_INT
    ```

---

## Rotation et Décalage

26. **RLF f,d**  
    Rotation à gauche de `f` via le **Carry**. Affecte C.  
    ```assembly
    ; Avant : C=0, f=0b10110011
    RLF VALEUR, 1   ; f=0b01100110, C=1
    ```

27. **RRF f,d**  
    Rotation à droite de `f` via le **Carry**. Affecte C.  
    ```assembly
    ; Avant : C=1, f=0b10110010
    RRF VALEUR, 1   ; f=0b11011001, C=0
    ```

---

## Branchement et Sous-programmes

28. **GOTO k**  
    Saut inconditionnel à l'adresse `k` (2 cycles).  
    ```assembly
    GOTO BOUCLE     ; Saute à l'étiquette BOUCLE
    ```

29. **CALL k**  
    Appel d'un sous-programme à l'adresse `k`. Empile PC+1. (2 cycles)  
    ```assembly
    CALL INIT_LCD   ; Appelle le sous-programme INIT_LCD
    ```

30. **RETURN**  
    Retour de sous-programme — dépile et charge PC. (2 cycles)  
    ```assembly
    RETURN          ; Retour à l'appelant
    ```

31. **RETLW k**  
    Retour de sous-programme avec W = constante `k`. (2 cycles)  
    ```assembly
    RETLW 0x00      ; W = 0, puis retour
    ```

32. **RETFIE**  
    Retour d'interruption — dépile PC et réactive GIE. (2 cycles)  
    ```assembly
    RETFIE          ; Fin de routine d'interruption
    ```

---

## Contrôle du Processeur

33. **NOP**  
    Aucune opération — délai d'un cycle machine.  
    ```assembly
    NOP             ; Attente 1 cycle (≈ 200 ns à 20 MHz)
    ```

34. **SLEEP**  
    Met le PIC en mode veille (basse consommation). Arrête l'oscillateur.  
    ```assembly
    SLEEP           ; Entre en mode veille
    ```

35. **CLRWDT**  
    Remet à zéro le chien de garde (Watchdog Timer) pour éviter un reset.  
    ```assembly
    CLRWDT          ; Réinitialise le WDT
    ```

---

## Exemple Complet — Parcourir un Tableau avec ADDFSR

```assembly
; Contexte : FSR pointe sur le début d'un tableau en RAM.
; On lit 4 octets consécutifs et on les additionne dans W.

    ORG     0x000
    GOTO    MAIN

    ORG     0x020
TABLEAU
    DT      0x10, 0x20, 0x30, 0x40  ; 4 valeurs en RAM

MAIN
    MOVLW   HIGH TABLEAU    ; Charger adresse haute
    MOVWF   FSR1H
    MOVLW   LOW  TABLEAU    ; Charger adresse basse
    MOVWF   FSR1L

    CLRW                    ; W = 0 (accumulateur)
    MOVLW   4               ; Compteur = 4 itérations
    MOVWF   COMPTEUR

BOUCLE
    ADDWF   INDF1, 0        ; W = W + [FSR1]
    ADDFSR  FSR1, 1         ; FSR1 = FSR1 + 1 (instruction clé !)
    DECFSZ  COMPTEUR, 1     ; Compteur--, skip si = 0
    GOTO    BOUCLE

    MOVWF   RESULTAT        ; Stocker la somme
    SLEEP
    END
```

---

## Tableau Récapitulatif des Drapeaux Affectés

| Instruction | Z | C | DC |
|-------------|:-:|:-:|:--:|
| ADDLW / ADDWF | ✓ | ✓ | ✓ |
| SUBLW / SUBWF | ✓ | ✓ | ✓ |
| ANDLW/IORWF/XORLW | ✓ | — | — |
| INCF / DECF | ✓ | — | — |
| COMF / MOVF | ✓ | — | — |
| RLF / RRF | — | ✓ | — |
| CLRF / CLRW | ✓ | — | — |

---

## Notes Importantes

- **Registre W** : accumulateur central, presque toutes les opérations passent par lui.
- **Banques mémoire** : utiliser `BSF STATUS, RP0` / `BCF STATUS, RP0` pour changer de banque.
- **Cycles** : 1 cycle machine = 4 périodes d'horloge. Les sauts (`GOTO`, `CALL`, `RETURN`, `RETFIE`) = **2 cycles**.
- **INCFSZ / DECFSZ / BTFSC / BTFSS** : 1 cycle si pas de saut, **2 cycles** si saut effectué.
- **FSR (File Select Register)** : registre d'index pour l'adressage indirect via `INDF`.

---

<h3 align="center">🧑🏻‍💻 | Made By : <a href="https://github.com/t4lhawi" target="_blank">Mohamed Talhaoui</a></h3>
