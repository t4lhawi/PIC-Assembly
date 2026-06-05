LIST P=16F84A
#include <P16F84A.inc>
__CONFIG _XT_OSC & _WDT_ON

ORG 0x00

START:
    BTFSS STATUS, TO
    GOTO RESET_WDT

NORMAL:
    GOTO NORMAL     ; pas de CLRWDT, donc le WDT provoquera un reset

RESET_WDT:
    MOVLW 0xAA
    MOVWF 0x70

FIN:
    GOTO FIN

END
