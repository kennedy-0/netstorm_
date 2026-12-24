
#!/bin/bash

# Cores
VERDE='\e[1;32m'
AMARELO='\e[1;33m'
ROXO='\e[1;35m'

VERMELHO='\e[1;31m'
RESET='\e[0m'

menu() {
    echo
    echo -e "${ROXO}Author: Cyber Wanderer${RESET}"
    echo -e "${ROXO}Name: Net-Strom${RESET}"
    echo -e "${ROXO}GitHub: https://github.com/kennedy-0${RESET}"
    echo
}

install() {
    echo -e "${AMARELO}Installing Net-Strom...${RESET}"
    cd "$HOME" || return 1
    cd "$HOME/netstorm_" || return 1
    python3 -m venv venv || return 1
    venv/bin/python -m pip install --upgrade pip || return 1
    venv/bin/python -m pip install requests || return 1

    mkdir -p "$HOME/.local/bin" || return 1

    cat > "$HOME/.local/bin/net-strom" <<EOF
#!/bin/bash
cd "$HOME/netstorm_" || exit 1
exec "$HOME/netstorm_/venv/bin/python" "$HOME/netstorm_/main.py" "\$@"
EOF

    chmod +x "$HOME/.local/bin/net-strom" || return 1

    if ! grep -qF 'export PATH="$HOME/.local/bin:$PATH"' "$HOME/.bashrc"; then
        echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"
    fi

    export PATH="$HOME/.local/bin:$PATH"

    echo
    source ~/.bashrc
    echo -e "${VERDE}Net-Strom installed successfully!${RESET}"
    echo -e "${VERDE}Execute com: net-strom${RESET}"

    return 0
}

opcao() {
    read -r -p"Deseja instalar o Net-Strom? (y/n): " resposta

    case "$resposta" in
        y|Y)
            if install; then
                echo -e "${VERDE}Instalação concluída!${RESET}"
            else
                echo -e "${VERMELHO}Falha na instalação do Net-Strom!${RESET}"
                exit 1
            fi
            ;;
        n|N)
            echo -e "${AMARELO}Instalação cancelada.${RESET}"
            exit 0
            ;;
        *)
            echo -e "${AMARELO}Opção inválida!${RESET}"
            opcao
            ;;
    esac
}

menu
opcao
