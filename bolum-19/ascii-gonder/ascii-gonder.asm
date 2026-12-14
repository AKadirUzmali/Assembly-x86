; ----------------------------------------------------------------------------------------------------------------
; Kişi      :: Abdulkadir U.
; Tarih     :: 2026/12/12
; Başlık    :: ASCII Gönder
; Açıklama  :: 8251 kullanarak gelen seri ASCII karakterin bir fazlasını gönderen assembly progrgam
; ----------------------------------------------------------------------------------------------------------------
            PAGE 60, 80
            TITLE 8251 seri veri alma ve gönderme
STACK       SEGMENT PARA STACK 'STACK'
            DW 20 DUP(?)
STACK       ENDS
CODE        SEGMENT PARA 'CODE'
            ASSUME CS:CODE, SS:STACK
START       PROC FAR                                    ; ana yordam
            MOV DX, 020Ah
            MOV AL, 01001101B
            OUT DX, AL                                  ; kip yazmaç erişimi
            MOV AL, 40H
            OUT DX, AL                                  ; kontrol yazmacı ile 8251 reset'leme
            MOV AL, 01001101B
            OUT DX, AL                                  ; kip: 1 stop, parity yok, 8 veri bti'i, 1 çarpan
            MOV AL, 00010101B
            OUT DX, AL                                  ; kontrol: veri alma ve gönderme aktif, hata bit'lerini temizle
    ENDLESS:
            MOV DX, 020Ah                               ; durum yazmaç adresi
    TEKRAR:
            IN AL, DX                                   ; durum yazmacını oku
            AND AL, 02H                               ; RxRDY bit'ini kontrol et
            JZ TEKRAR                                   ; RxRDY 1 olmadığı sürece takrarla
            MOV DX, 0208H                               ; veri yazmacı
            IN AL, DX                                   ; alınan veriyi oku
            INC AL                                      ; AL <- alınan verinin ASCII değer olarak bir fazlası
            MOV BL, AL
            MOV DX, 020Ah                               ; durum yazmaç adresi
    TEKRAR2:
            IN AL, DX                                   ; durum yazmacını oku
            AND AL, 01H                                 ; TxRDY bit'ini kontrol et
            JZ TEKRAR2                                  ; TxRDY 1 olmadığı sürece tekrarla
            MOV DX, 0208H                               ; veri yazmacı
            MOV AL, BL
            OUT DX, AL                                  ; seri olarak alıglanan karakterin
            JMP ENDLESS                                 ;
START       ENDP
CODE        ENDS
            END START