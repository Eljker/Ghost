#!/data/data/com.termux/files/usr/bin/bash

# --- PALETA DE COLORES ---
b='\033[1;34m' # Azul
g='\033[1;32m' # Verde
r='\033[1;31m' # Rojo
w='\033[1;37m' # Blanco
nc='\033[0m'    # Reset

# --- INTERFAZ PROFESIONAL ---
function banner() {
    clear
    echo -e "${b}      ________  __                      __   ${nc}"
    echo -e "${b}     / ____/ /_  ____  _____/ /_  (_)___  / / ____/${nc}"
    echo -e "${b}    / / __/ __ \/ __ \/ ___/ __/ / / __ \/ / / __  ${nc}"
    echo -e "${w}   / /_/ / / / / /_/ (__  ) /_  / / /_/ / / /_/ /  ${nc}"
    echo -e "${w}   \____/_/ /_/\____/____/\__/ /_/\____/_/\____/   ${nc}"
    echo -e "   ${r}--- ELITE DEFENSE & ANONYMITY SYSTEM ---${nc}"
    echo -e "            ${g}Powered by: Ghost-Shield Engine${nc}\n"
    echo -e "                   ${g}Made by:Cryp7ip${nc}\n"
}

# --- BUCLE PRINCIPAL ---
while true; do
    banner
    echo -e "${g}[1]${w} VPN/TOR LAYER (Activar Invisibilidad)"
    echo -e "${g}[2]${w} MAC SPOOFING (Identidad de Hardware Falsa)"
    echo -e "${g}[3]${w} ANTI-FORENSIC (Limpieza de Evidencias)"
    echo -e "${g}[4]${w} STATUS (Ver mi identidad actual)"
    echo -e "${r}[5]${w} SELF-DESTRUCT (Borrar todo y salir)"
    echo -e "${w}[0] SALIR"
    echo -ne "\n${b}GhostShield-Prompt>${nc} "
    read opt

    case $opt in
        1)
            echo -e "\n${g}[*] Verificando Tor...${nc}"
            if ! command -v tor &> /dev/null; then
                pkg install tor -y
            fi
            tor > /dev/null &
            echo -e "${g}[+] Capa Tor activada en segundo plano.${nc}"
            read -p "Presiona Enter para continuar..."
            ;;
        2)
            echo -e "\n${b}[*] Generando nueva MAC aleatoria...${nc}"
            # Generamos MAC sin depender de macchanger
            NUEVA_MAC=$(printf '00:%02x:%02x:%02x:%02x:%02x' $((RANDOM%256)) $((RANDOM%256)) $((RANDOM%256)) $((RANDOM%256)) $((RANDOM%256)))
            echo -e "${g}[+] Nueva identidad virtual: ${w}$NUEVA_MAC${nc}"
            echo -e "${b}[i] Nota: Android cambia la física por ti al reconectar Wi-Fi.${nc}"
            read -p "Presiona Enter..."
            ;;
        3)
            echo -e "\n${r}[!] Iniciando barrido anti-forense...${nc}"
            history -c
            rm -rf ~/.bash_history
            rm -rf ~/.cache
            # Borra rastros comunes de herramientas de hacking
            find $HOME -name "*nmap*" -delete 2>/dev/null
            echo -e "${g}[+] Limpieza completada. No quedan rastros en el historial.${nc}"
            read -p "Presiona Enter..."
            ;;
        4)
            banner
            echo -e "${b}>> DATOS DE IDENTIDAD <<${nc}"
            echo -ne "${w}IP Pública: ${nc}" && curl -s --connect-timeout 5 ifconfig.me || echo "Sin conexión"
            echo -e "\n${w}Usuario Termux: ${nc}$(whoami)"
            echo -e "${w}Directorio Seguro: ${nc}$HOME"
            read -p "Presiona Enter..."
            ;;
        5)
            echo -e "\n${r}[!!!] ADVERTENCIA: Se borrarán TODOS tus datos de Termux.${nc}"
            read -p "¿Confirmas la autodestrucción? (s/n): " confirm
            if [ "$confirm" == "s" ]; then
                echo -e "${r}Borrando huellas... Adiós, fantasma.${nc}"
                rm -rf $HOME/*
                exit
            fi
            ;;
        0)
            echo -e "\n${b}Saliendo del modo sombra...${nc}"
            exit
            ;;
        *)
            echo -e "\n${r}Opción no válida.${nc}"
            sleep 1
            ;;
    esac
done

