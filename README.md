# ⚡ Net-Strom

### DDoS Testing | Cybersecurity | Python Development

**Net-Strom** é uma ferramenta desenvolvida em Python para simulação de ataques de Distributed Denial of Service (DDoS), voltada ao estudo de segurança de redes, análise de disponibilidade e testes controlados de aplicações e serviços.

O projeto foi desenvolvido por **Cyber Wanderer**, com foco em explorar conceitos de ataques de negação de serviço, comunicação HTTP, concorrência e comportamento de infraestruturas diante de grandes volumes de requisições.

---

## 📌 Sobre o projeto

O Net-Strom é um projeto de Cybersecurity que aborda o funcionamento de ataques DDoS (Distributed Denial of Service), uma técnica de negação de serviço que busca comprometer a disponibilidade de sistemas por meio de um volume elevado de tráfego ou solicitações.

Em um cenário de DDoS, múltiplas fontes podem direcionar tráfego simultaneamente para um determinado serviço, causando sobrecarga de recursos, aumento de latência ou indisponibilidade.

A ferramenta foi desenvolvida em Python para estudar esse tipo de comportamento e explorar conceitos relacionados à comunicação entre aplicações, processamento de requisições e segurança de infraestruturas de rede.

O projeto também utiliza Bash para automatizar a instalação e preparar o ambiente de execução.

## 🎯 Objetivos

- Estudar o funcionamento de ataques de negação de serviço.
- Compreender os impactos de grandes volumes de requisições sobre aplicações.
- Explorar conceitos de comunicação HTTP.
- Estudar concorrência e gerenciamento de recursos em Python.
- Compreender mecanismos de proteção e mitigação contra ataques DDoS.
- Desenvolver conhecimentos práticos em segurança de redes e infraestrutura.

## 🌐 O que é DDoS?

DDoS significa *Distributed Denial of Service*, ou Negação de Serviço Distribuída.

É um tipo de ataque cibernético no qual diversas fontes enviam tráfego ou solicitações a um serviço, com o objetivo de consumir seus recursos e prejudicar sua disponibilidade.

### Como funciona?

De maneira geral, um ataque DDoS envolve três elementos:

**1. Origem do tráfego**

Diversos dispositivos ou fontes podem participar do envio de solicitações.

**2. Serviço de destino**

O servidor, aplicação ou infraestrutura que recebe o volume de tráfego.

**3. Impacto na disponibilidade**

O excesso de solicitações pode consumir recursos como processamento, memória, conexões e largura de banda, comprometendo o funcionamento do serviço.

### Principais categorias de DDoS

| Categoria | Descrição |
|---|---|
| Volumétrico | Busca consumir a largura de banda disponível. |
| Protocolos | Explora limitações no processamento de protocolos de rede. |
| Camada de aplicação | Sobrecarrega aplicações por meio de solicitações direcionadas. |

O estudo dessas categorias ajuda a compreender os riscos e desenvolver mecanismos de defesa.

## ✨ Características do projeto

- **Desenvolvimento em Python:** implementação da lógica principal.
- **Comunicação HTTP:** utilização da biblioteca Requests.
- **Instalação automatizada:** configuração por meio de Shell Script.
- **Ambiente virtual:** isolamento das dependências Python.
- **Execução pelo terminal:** inicialização por comando personalizado.
- **Ambiente Linux:** direcionamento para distribuições baseadas em Arch Linux.

## 🛠️ Tecnologias utilizadas

| Tecnologia | Finalidade |
|---|---|
| Python 3 | Desenvolvimento da aplicação |
| Bash | Automação da instalação |
| Git | Controle de versão |
| Requests | Comunicação HTTP |
| Linux | Ambiente de execução |

## 📂 Estrutura do projeto

```text
Net-Strom/
│
├── .git/
│
├── venv/
│
├── Install.sh
│
├── LICENSE
│
├── main.py
│
└── README.md
```

### Descrição dos arquivos

**`main.py`**

Arquivo principal responsável pela execução da aplicação e implementação da lógica desenvolvida em Python.

**`Install.sh`**

Script de instalação responsável por preparar o ambiente, criar o ambiente virtual e instalar as dependências necessárias.

**`venv/`**

Ambiente virtual Python utilizado para manter as bibliotecas isoladas da instalação global do sistema.

**`LICENSE`**

Arquivo que estabelece os termos de utilização, modificação e distribuição do projeto.

---

## 💻 Requisitos

Antes de instalar, certifique-se de possuir:

- Sistema operacional Linux.
- Python 3.
- Git.
- Bash.
- Conexão com a internet.

### Distribuições direcionadas

- Arch Linux.
- CachyOS.
- Outras distribuições baseadas em Arch Linux, mediante configuração adequada.

## 📥 Instalação

### 1. Instale as dependências

No Arch Linux ou CachyOS:

```bash
sudo pacman -S --needed git python python-pip
```

### 2. Clone o repositório

```bash
git clone https://github.com/kennedy-0/netstorm_.git
```

### 3. Entre no diretório

```bash
cd netstorm_
```

### 4. Execute o instalador

```bash
bash Install.sh
```

O instalador prepara o ambiente virtual Python e instala as dependências configuradas.

## ⚙️ Instalação manual

Caso prefira configurar o ambiente manualmente:

Crie o ambiente virtual:

```bash
python3 -m venv venv
```

Ative o ambiente:

```bash
source venv/bin/activate
```

Instale a dependência conhecida:

```bash
pip install requests
```

## 🚀 Execução

Após a instalação, execute:

```bash
python main.py
```

Caso o instalador tenha configurado o comando global:

```bash
net-strom
```

O comando personalizado permite iniciar a aplicação sem precisar acessar manualmente o diretório do projeto.

## 🔧 Gerenciamento do ambiente Python

Para ativar o ambiente virtual:

```bash
source venv/bin/activate
```

Para sair do ambiente virtual:

```bash
deactivate
```

Para atualizar a biblioteca Requests:

```bash
venv/bin/python -m pip install --upgrade requests
```

## 🛡️ Segurança e mitigação de DDoS

Além de compreender o funcionamento dos ataques, é importante conhecer as estratégias utilizadas para proteger aplicações e infraestruturas.

Algumas medidas de proteção incluem:

- **Rate Limiting:** limitar a quantidade de solicitações permitidas por origem.
- **Firewall:** controlar e filtrar conexões de rede.
- **WAF:** identificar e bloquear padrões maliciosos na camada de aplicação.
- **Monitoramento:** acompanhar tráfego, conexões e consumo de recursos.
- **CDN e proteção anti-DDoS:** distribuir tráfego e ajudar a absorver solicitações maliciosas.
- **Sistemas de detecção:** identificar padrões anormais de tráfego.

## ⚠️ Uso responsável

O Net-Strom é uma ferramenta relacionada ao estudo de ataques DDoS e segurança de redes.

Sua utilização deve ocorrer exclusivamente em ambientes próprios, laboratórios controlados ou sistemas para os quais exista autorização expressa.

Não utilize a ferramenta contra servidores, aplicações ou infraestruturas de terceiros sem autorização.

A realização de ataques DDoS não autorizados pode causar indisponibilidade de serviços, prejuízos operacionais e consequências legais.

O desenvolvedor não incentiva atividades maliciosas ou o uso indevido da ferramenta.

## 🚧 Estado do projeto

O Net-Strom está sujeito a atualizações e melhorias.

Novas funcionalidades, correções e ajustes poderão ser adicionados conforme a evolução do projeto.

## 📄 Licença

Consulte o arquivo `LICENSE` disponível neste repositório para conhecer os termos de utilização, modificação e distribuição.

---

## 👨‍💻 Desenvolvedor

**Cyber Wanderer — Daniel Kennedy**

Áreas de interesse:

- Cybersecurity
- Software Development
- Embedded Systems
- Network Security
- Linux
- Automação
- Python Development

GitHub: https://github.com/kennedy-0

Repositório: https://github.com/kennedy-0/netstorm_

---

<p align="center">
  <strong>NET-STROM</strong>
  <br>
  DDoS Testing | Cybersecurity | Python
  <br><br>
  Desenvolvido por <strong>Cyber Wanderer</strong>
</p>
