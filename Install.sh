#color
VERDE='\e[1;32m'
AMARELO='\e[1;33m'
ROXO='\e[1;35m'
RESET='\e[0m'

echo
menu() {
echo -e "${ROXO}Author: Cyber Wanderer${RESET}"
echo -e "${ROXO}Name: Net-Strom${RESET}"
echo -e "${ROXO}GitHub: https://github.com/kennedy-0${RESET}"
}

install(){
    echo -e "${AMARELO}Installing Net-Strom...${RESET}" 
    cd "$HOME" || return 1
    git clone https://github.com/kennedy-0/netstorm_.git || return 1
    cd "$HOME/netstorm_" || return 1
    python3 -m venv venv || return 1
    venv/bin/python -m pip install requests || return 1
    mkdir -p "$HOME/.local/bin"
    cat > "$HOME/.local/bin/net-strom" <<EOF
#!/bin/bash
cd "$HOME/netstorm_" || exit 1
exec "$HOME/netstorm_/venv/bin/python" "$HOME/netstorm_/main.py" "\$@"
EOF
    chmod +x "$HOME/.local/bin/net-strom"
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"
    echo -e "${VERDE}Net-Strom installed successfully!${RESET}"
    echo -e "${VERDE}Execute com: net-strom${RESET}"
    source ~/.bashrc
    exit 0
}
opcao() {
    read -p "Deseja instalar o Net-Strom? (y/n): " resposta

    if [[ "$resposta" == "y" || "$resposta" == "Y" ]]; then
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
