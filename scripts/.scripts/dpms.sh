#!/usr/bin/env bash

while true; do
    # Obtém o status atual do DPMS
    status=$(xset q | grep -A 3 "DPMS (" | sed 's/^[ \t]*//')

    choice=$(dialog --clear --backtitle "Controle X11 DPMS" \
        --title "Configurações de Energia do Monitor" \
        --menu "Status Atual:\n$status\n\nEscolha uma ação:" 18 55 6 \
        1 "Ativar DPMS (+dpms)" \
        2 "Desativar DPMS (-dpms)" \
        3 "Definir tempos (Standby / Suspend / Off)" \
        4 "Desligar monitor agora (force off)" \
        5 "Desativar bloqueio/economia total (Modo Apresentação)" \
        6 "Sair" \
        3>&1 1>&2 2>&3)

    clear
    case $choice in
        1)
            xset +dpms
            ;;
        2)
            xset -dpms
            ;;
        3)
            times=$(dialog --inputbox "Digite os tempos em segundos (Standby Suspend Off):\nEx: 600 900 1200" 10 50 "600 900 1200" 3>&1 1>&2 2>&3)
            if [ -n "$times" ]; then
                xset dpms $times
            fi
            ;;
        4)
            # Pequeno atraso para evitar que soltar a tecla Enter acorde a tela
            sleep 0.5 && xset dpms force off
            ;;
        5)
            xset s off -dpms
            ;;
        *)
            break
            ;;
    esac
done

