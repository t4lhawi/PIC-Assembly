
> Architecture **RISC 8 bits** — ~35 instructions, registre de travail **W (WREG)**.  
> Paramètre `d` : `W` ou `0` = résultat dans **W**, `F` ou `1` = résultat dans **f**.  
> Paramètre `b` : numéro de bit (0–7).


# Plan du Contenu :

- ## **[Architecture du PIC16F84](#1-architecture-du-pic16f84)**
   - **[Registres Spéciaux](#architecture-du-pic16f84)**
   - **[Ports I/O](#1-architecture-du-pic16f84)**
   - **[Banques Mémoire](#1-architecture-du-pic16f84)**

- ## **[Registre STATUS](#2-registre-status)**
   - **[RP0 — Sélection de Banque](#registre-status)**
   - **[Z — Flag Zéro](#2-registre-status)**
   - **[C — Flag Retenue](#2-registre-status)**

- ## **[Structure d'un Programme](#structure-dun-programme)**
   - **[ORG 0x00 — Point d'Entrée Principal](#3-structure-dun-programme)**
   - **[ORG 0x04 — Vecteur d'Interruption](#3-structure-dun-programme)**

- ## **[Instructions de Déplacement](#instructions-de-déplacement)**
   - **[MOVLW k](#instructions-de-déplacement)**
   - **[MOVWF f](#instructions-de-déplacement)**
   - **[MOVF f,d](#instructions-de-déplacement)**

- ## **[Instructions Logiques / Binaires](#instructions-logiques--binaires)**
   - **[ANDLW / ANDWF](#instructions-logiques--binaires)**
   - **[IORLW / IORWF](#instructions-logiques--binaires)**
   - **[XORLW / XORWF](#instructions-logiques--binaires)**

- ## **[Instructions Arithmétiques](#instructions-arithmétiques)**
   - **[ADDLW / ADDWF](#instructions-arithmétiques)**
   - **[SUBLW / SUBWF](#instructions-arithmétiques)**
   - **[INCF / DECF](#instructions-arithmétiques)**
   - **[INCFSZ / DECFSZ](#instructions-arithmétiques)**

- ## **[Instructions de Contrôle / Saut](#instructions-de-contrôle--saut)**
   - **[GOTO / CALL](#instructions-de-contrôle--saut)**
   - **[RETURN / RETLW](#instructions-de-contrôle--saut)**
   - **[RETFIE](#instructions-de-contrôle--saut)**

- ## **[Instructions de Manipulation de Bits](#instructions-de-manipulation-de-bits)**
   - **[BSF / BCF](#instructions-de-manipulation-de-bits)**
   - **[BTFSC / BTFSS](#instructions-de-manipulation-de-bits)**

- ## **[Instructions Diverses](#instructions-diverses)**
   - **[NOP / CLRW / CLRF](#instructions-diverses)**
   - **[SWAPF / COMF](#instructions-diverses)**
   - **[RLF / RRF](#instructions-diverses)**
   - **[SLEEP / CLRWDT](#instructions-diverses)**

- ## **[Adressage Indirect — FSR / INDF](#4-adressage-indirect-fsr--indf)**

- ## **[Temporisation Logicielle](#5-temporisation-logicielle)**

- ## **[Timer0 (TMR0)](#6-timer0)**
   - **[OPTION_REG — Prescaler & Source d'Horloge](#6-timer0)**
   - **[T0IF — Flag de Débordement](#6-timer0)**

- ## **[Interruptions](#7-interruptions)**
   - **[Registre INTCON](#7-interruptions)**
   - **[Sauvegarde & Restauration du Contexte](#7-interruptions)**

- ## **[Watchdog Timer (WDT)](#8-watchdog-timer-wdt)**

<!---
<h3 align="center"><a href="https://ww1.microchip.com/downloads/jp/DeviceDoc/jp547043.pdf" target="_blank">Data Sheet - PIC18(L)F2X/4XK22</a></h3>
-->
---

<h3 align="center"><a href="https://github.com/t4lhawi/Embedded-C" target="_blank">Programmation en C Embarqué</a></h3>

---

## Architecture du PIC16F84

- Microcontrôleur **8 bits**, architecture **RISC**
- **Deux banques mémoire** : Bank 0 et Bank 1 (sélectionnées via **RP0** du registre STATUS)
- **Ports** : PORTA (5 bits : RA0–RA4) et PORTB (8 bits : RB0–RB7)
- **Registres spéciaux** : WREG, STATUS, FSR, INDF, TMR0, PCL, INTCON, OPTION_REG, TRISB, TRISA

---

## Registre STATUS

| Bit | Nom | Rôle |
|-----|-----|------|
| RP0 | Bank Select | `0` = Bank 0, `1` = Bank 1 |
| Z   | Zero Flag   | `1` si le résultat est nul |
| C   | Carry Flag  | Retenue des opérations arithmétiques |

---

## Structure d'un Programme

```assembly
    ORG 0x00        ; Point d'entrée du programme principal
    ; ... instructions utilisateur ...

    ORG 0x04        ; Vecteur d'interruption
    ; ... routine d'interruption ...

    END             ; Fin du programme
```

---

## Instructions de Déplacement

1. **MOVLW k**  
   Charge la constante `k` dans W.  
   ```assembly
   MOVLW 0x25      ; W = 0x25
   ```

2. **MOVWF f**  
   Copie W dans le registre `f` (adresse mémoire).  
   ```assembly
   MOVWF PORTB     ; PORTB = W
   MOVWF 0x20      ; Mémoire[0x20] = W
   ```

3. **MOVF f,d**  
   Copie le contenu de `f` dans W (`d=W`) ou dans `f` lui-même (`d=F`). Affecte **Z**.  
   ```assembly
   MOVF PORTA, W   ; W = PORTA
   MOVF TEMP, F    ; Teste TEMP (Z=1 si TEMP=0)
   ```

---

## Instructions Logiques / Binaires

4. **ANDLW k**  
   ET logique entre W et la constante `k`. Affecte **Z**.  
   ```assembly
   ANDLW 0x0F      ; W = W AND 0x0F  (isole le nibble bas)
   ```

5. **ANDWF f,d**  
   ET logique entre W et `f`. Affecte **Z**.  
   ```assembly
   ANDWF PORTA, W  ; W = W AND PORTA
   ```

6. **IORLW k**  
   OU inclusif entre W et la constante `k`. Affecte **Z**.  
   ```assembly
   IORLW 0x80      ; W = W OR 0x80  (met le bit 7 à 1)
   ```

7. **IORWF f,d**  
   OU inclusif entre W et `f`. Affecte **Z**.  
   ```assembly
   IORWF FLAGS, F  ; FLAGS = FLAGS OR W
   ```

8. **XORLW k**  
   OU exclusif entre W et la constante `k`. Affecte **Z**.  
   ```assembly
   XORLW 0xFF      ; W = NOT W  (complément via XOR)
   ```

9. **XORWF f,d**  
   OU exclusif entre W et `f`. Affecte **Z**.  
   ```assembly
   XORWF PORTB, F  ; Inverse tous les bits de PORTB
   ```

---

## Instructions Arithmétiques

10. **ADDLW k**  
    Additionne la constante `k` à W. Affecte **C, Z**.  
    ```assembly
    ADDLW 0x05      ; W = W + 5
    ```

11. **ADDWF f,d**  
    Additionne W et `f`. Affecte **C, Z**.  
    ```assembly
    ADDWF COMPTEUR, F ; COMPTEUR = COMPTEUR + W
    ```

12. **SUBLW k**  
    Soustrait W de la constante k (W = k − W). Affecte **C, Z**.  
    ```assembly
    SUBLW 0x10      ; W = 0x10 - W
    ```

13. **SUBWF f,d**  
    Soustrait W de `f`. Affecte **C, Z**.  
    ```assembly
    SUBWF TOTAL, F  ; TOTAL = TOTAL - W
    ```

14. **INCF f,d**  
    Incrémente `f` de 1. Affecte **Z**.  
    ```assembly
    INCF COMPTEUR, F ; COMPTEUR = COMPTEUR + 1
    ```

15. **DECF f,d**  
    Décrémente `f` de 1. Affecte **Z**.  
    ```assembly
    DECF COMPTEUR, F ; COMPTEUR = COMPTEUR - 1
    ```

16. **INCFSZ f,d**  
    Incrémente `f`, **saute** l'instruction suivante si résultat = 0.  
    ```assembly
    INCFSZ CPTR, F  ; CPTR++, skip si CPTR = 0
    GOTO   BOUCLE
    ```

17. **DECFSZ f,d**  
    Décrémente `f`, **saute** l'instruction suivante si résultat = 0.  
    ```assembly
    DECFSZ CPTR, F  ; CPTR--, skip si CPTR = 0
    GOTO   BOUCLE
    ```

---

## Instructions de Contrôle / Saut

18. **GOTO addr**  
    Saut inconditionnel à l'adresse `addr` (2 cycles).  
    ```assembly
    GOTO BOUCLE     ; Saute à l'étiquette BOUCLE
    ```

19. **CALL addr**  
    Appel d'un sous-programme à `addr`. Empile PC+1. (2 cycles)  
    ```assembly
    CALL INIT_LCD   ; Appelle le sous-programme INIT_LCD
    ```

20. **RETURN**  
    Retour d'un sous-programme — dépile et charge PC. (2 cycles)  
    ```assembly
    RETURN          ; Retour à l'instruction suivant le CALL
    ```

21. **RETLW k**  
    Retour de sous-programme avec W = constante `k`. (2 cycles)  
    ```assembly
    RETLW 0x00      ; W = 0 puis retour à l'appelant
    ```

22. **RETFIE**  
    Retour d'interruption — dépile PC et réactive **GIE**. (2 cycles)  
    ```assembly
    RETFIE          ; Fin de routine d'interruption
    ```

---

## Instructions de Manipulation de Bits

23. **BSF f,b**  
    Met le bit `b` du registre `f` à **1**.  
    ```assembly
    BSF STATUS, RP0 ; Passe en Bank 1
    BSF PORTB, 0    ; Met RB0 à 1 (LED allumée)
    ```

24. **BCF f,b**  
    Met le bit `b` du registre `f` à **0**.  
    ```assembly
    BCF STATUS, RP0 ; Revient en Bank 0
    BCF TRISB, 0    ; Configure RB0 en sortie
    ```

25. **BTFSC f,b**  
    Teste le bit `b` de `f` — **saute si = 0** (Bit Test, Skip if Clear).  
    ```assembly
    BTFSC PORTA, 0  ; Skip si RA0 = 0
    GOTO  ALLUME    ; Sinon, aller à ALLUME
    ```

26. **BTFSS f,b**  
    Teste le bit `b` de `f` — **saute si = 1** (Bit Test, Skip if Set).  
    ```assembly
    BTFSS INTCON, GIE ; Skip si interruptions activées
    GOTO  PAS_INT
    ```

---

## Instructions Diverses

27. **NOP**  
    Aucune opération — délai d'un cycle machine.  
    ```assembly
    NOP             ; Attente 1 cycle  (utile dans les temporisations)
    ```

28. **CLRW**  
    Efface W (W = 0). Affecte **Z**.  
    ```assembly
    CLRW            ; W = 0
    ```

29. **CLRF f**  
    Efface le registre `f` (f = 0). Affecte **Z**.  
    ```assembly
    CLRF PORTB      ; PORTB = 0x00
    ```

30. **CLRWDT**  
    Remet à zéro le chien de garde (Watchdog Timer).  
    ```assembly
    CLRWDT          ; Réinitialise le WDT pour éviter un reset
    ```

31. **SWAPF f,d**  
    Échange le nibble haut et le nibble bas de `f`.  
    ```assembly
    SWAPF TEMP, W   ; W = nibbles de TEMP échangés
    ```

32. **COMF f,d**  
    Complément à 1 de `f`. Affecte **Z**.  
    ```assembly
    COMF MASQUE, W  ; W = NOT MASQUE
    ```

33. **RLF f,d**  
    Rotation à gauche de `f` via le Carry. Affecte **C**.  
    ```assembly
    ; Avant : C=0, VALEUR=0b10110011
    RLF VALEUR, F   ; VALEUR=0b01100110, C=1
    ```

34. **RRF f,d**  
    Rotation à droite de `f` via le Carry. Affecte **C**.  
    ```assembly
    ; Avant : C=1, VALEUR=0b10110010
    RRF VALEUR, F   ; VALEUR=0b11011001, C=0
    ```

35. **SLEEP**  
    Met le PIC en mode veille (basse consommation). Arrête l'oscillateur.  
    ```assembly
    SLEEP           ; Entre en mode veille
    ```

---

## 4. Adressage Indirect (FSR / INDF)

L'adressage indirect permet de parcourir dynamiquement la mémoire RAM via les registres **FSR** (pointeur) et **INDF** (fenêtre sur la valeur pointée).

```assembly
MOVLW 0x20
MOVWF FSR       ; FSR pointe sur l'adresse 0x20
MOVLW 0x55
MOVWF INDF      ; Écrit 0x55 à l'adresse 0x20  (via FSR)
```

---

## 5. Temporisation Logicielle

Deux boucles imbriquées pour créer un délai logiciel :

```assembly
    MOVLW 250
    MOVWF R1
D1:
    MOVLW 250
    MOVWF R2
D2:
    NOP             ; 1 cycle d'attente
    DECFSZ R2, F    ; R2--, skip si R2 = 0
    GOTO   D2
    DECFSZ R1, F    ; R1--, skip si R1 = 0
    GOTO   D1
                    ; Délai total ≈ 250 × 250 = 62 500 cycles
```

---

## 6. Timer0

- **TMR0** : compteur/temporisateur 8 bits
- Configuré via **OPTION_REG** (source d'horloge, prescaler, front actif)
- **T0IF** (bit 2 de INTCON) : flag de débordement de TMR0

```assembly
BSF  STATUS, RP0        ; Bank 1
MOVLW B'00000111'       ; Prescaler 1:256, horloge interne
MOVWF OPTION_REG
BCF  STATUS, RP0        ; Bank 0
```

---

## 7. Interruptions

- Vecteur d'interruption à **ORG 0x04**
- Registre **INTCON** — bits principaux :

| Bit | Nom  | Rôle |
|-----|------|------|
| 7 | GIE  | Autorisation globale des interruptions |
| 5 | T0IE | Autorisation interruption Timer0 |
| 4 | INTE | Autorisation interruption externe (RB0) |
| 2 | T0IF | Flag de débordement Timer0 (à effacer manuellement) |

```assembly
    ORG 0x04            ; Vecteur d'interruption
    ; Sauvegarde du contexte
    MOVWF W_SAVE
    SWAPF STATUS, W
    MOVWF STATUS_SAVE

    ; ... traitement de l'interruption ...

    ; Restauration du contexte
    SWAPF STATUS_SAVE, W
    MOVWF STATUS
    SWAPF W_SAVE, F
    SWAPF W_SAVE, W
    RETFIE              ; Retour + réactive GIE
```

---

## 8. Watchdog Timer (WDT)

- Timer de sécurité intégré : si non réinitialisé, provoque un **reset** du PIC.
- Le bit **TO** (TIME-OUT) du registre STATUS = `0` indique un reset causé par le WDT.
- Réinitialiser régulièrement avec `CLRWDT` dans la boucle principale.

```assembly
BOUCLE:
    CLRWDT              ; Réinitialise le WDT à chaque tour
    ; ... instructions utilisateur ...
    GOTO BOUCLE
```

---

## 9. Exemple Complet — Allumer une LED sur RB0

```assembly
; Objectif : Configurer RB0 en sortie et allumer une LED

    ORG 0x00

    BSF  STATUS, RP0    ; Aller en Bank 1 (pour accéder à TRISB)
    BCF  TRISB, 0       ; Mettre RB0 en sortie (bit = 0)
    BCF  STATUS, RP0    ; Revenir en Bank 0

    BSF  PORTB, 0       ; Mettre RB0 à 1  → LED allumée

    END
```

---

## 10. Bonnes Pratiques en Assembleur

- **Toujours commenter** son code (`;` pour les commentaires)
- **Utiliser des labels** plutôt que des adresses absolues
- **Sauvegarder le contexte** (W et STATUS) dans les routines d'interruption
- **Garder un style uniforme** : indentation cohérente, majuscules pour les mnémoniques
- **Initialiser les TRIS** avant d'utiliser les ports (Bank 1)
- **Réinitialiser le WDT** si le chien de garde est activé

---

## Tableau Récapitulatif des Drapeaux Affectés

| Instruction | Z | C |
|-------------|:-:|:-:|
| ADDLW / ADDWF | ✓ | ✓ |
| SUBLW / SUBWF | ✓ | ✓ |
| ANDLW / IORLW / XORLW | ✓ | — |
| ANDWF / IORWF / XORWF | ✓ | — |
| INCF / DECF | ✓ | — |
| INCFSZ / DECFSZ | — | — |
| COMF / MOVF | ✓ | — |
| RLF / RRF | — | ✓ |
| CLRF / CLRW | ✓ | — |

---

<h3 align="center">🧑🏻‍💻 | Made By : <a href="https://github.com/mohamedtalhaouii" target="_blank">Mohamed Talhaoui</a></h3>
