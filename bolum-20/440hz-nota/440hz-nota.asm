; ----------------------------------------------------------------------------------------------------------------
; Kişi      :: Abdulkadir U.
; Tarih     :: 2026/12/14
; Başlık    :: 440Hz Nota
; Açıklama  :: 8254 kullanarak 440Hz nota üretmek
; ----------------------------------------------------------------------------------------------------------------
            PAGE 60, 80
            TITLE 8254 440 Hz nota üretmek
STAK        SEGMENT PARA STACK 'STACK'
            DW 20 DUP(?)
STAK        ENDS
CODE        SEGMENT PARA 'CODE'
            ASSUME CS:CODE, SS:STAK
START       PROC FAR                                        ; ana yordam
            MOV AL, 00110101B
            OUT 0AFH, AL                                    ; CNTR0 16 bit, kip 3, binary
            MOV AX, 550
            OUT 09AH, AL
            MOV AL, 09AH
            OUT 09AH, AL                                    ; CNTR0 sayma değeri 550
    ENDLESS:
            JMP ENDLESS                                     ; sonsuz döngü
START       ENDP
CODE        ENDS
            END START