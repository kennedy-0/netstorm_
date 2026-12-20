#color
VERDE='\e[1;32m'
AMARELO='\e[1;33m'
ROXO='\e[1;35m'
RESET='\e[0m'

menu(){
    echo -e "${ROXO}Author: Cyber Wanderer${RESET}"
    echo -e "${ROXO}Name: Net-Strom${RESET}"
    echo -e "${ROXO}GitHub: https://github.com/kennedy-0${RESET}"
}
install(){
    echo -e "${VERDE}Iniciando a instalação do Net-Strom...${RESET}"
    cd
    mkdir Net-Strom
    git clone https://github.com/kennedy-0/_net_storm_.git
    cd _net_storm_
    python3 -m venv venv
    mv scripts venv
    pip3 install requests
    echo -e "${VERDE}Instalação concluída!${RESET}"
}
opcao() {
    read -p "Deseja instalar o Net-Strom? (s/n): " resposta

    if [[ "$resposta" == "s" || "$resposta" == "S" ]]; then
        echo -e "${VERDE}Instalando o Net-Strom...${RESET}"
        install
        echo -e "${VERDE}Net-Strom instalado com sucesso!${RESET}"

    elif [[ "$resposta" == "n" || "$resposta" == "N" ]]; then
        echo -e "${AMARELO}Instalação cancelada.${RESET}"
        exit 0

    else
        echo -e "${AMARELO}Opção inválida!${RESET}"
        opcao
    fi
}
menu
opcao
