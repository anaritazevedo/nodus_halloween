# nodus_halloween - Evento de Caça ao Tesouro e Poções (vRP)

![Framework](https://img.shields.io/badge/framework-vRP-blue.svg?style=for-the-badge)
![Language](https://img.shields.io/badge/lua-5.4-blue.svg?style=for-the-badge&logo=lua)
![License](https://img.shields.io/badge/license-MIT-green.svg?style=for-the-badge)
![Status](https://img.shields.io/badge/status-funcional-brightgreen.svg?style=for-the-badge)

---

Um script de evento de Halloween completo para FiveM (vRP). O script foca em uma **Caça ao Tesouro** com múltiplas etapas e **Poções Mágicas** com efeitos únicos e divertidos.

---

## 📜 Sobre o Projeto

Este projeto foi criado para trazer uma experiência de Halloween imersiva e interativa para servidores de FiveM que utilizam a framework vRP. Ele combina uma caça ao tesouro desafiadora com 26 etapas e pistas únicas, com um sistema divertido de poções mágicas que podem transformar o jogador ou dar bônus e penalidades.

## ✨ Funcionalidades Principais

-   🎃 **Caça ao Tesouro:** Um evento com 26 etapas pré-configuradas, cada uma com uma pista e uma localização diferente.
-   👑 **Comando de Admin:** O evento pode ser iniciado para todo o servidor usando o comando `/playHalloween` (requer permissão "Admin").
-   🏆 **Sistema de Recompensas:** Ao encontrar uma pista, o jogador recebe "Moedas de Halloween" e um "Balde de Abóbora".
-   🎲 **Raridade de Itens:** Os baldes de abóbora possuem 5 níveis de raridade: Comum, Incomum, Raro, Épico e Lendário.
-   🧪 **5 Poções Mágicas:** O script inclui 5 poções com efeitos únicos ativados ao usar:
    -   **Poção do Sapo:** Garante super-pulo por 15 segundos.
    -   **Poção do Gato:** Garante super-velocidade por 15 segundos.
    -   **Poção Metamorfa:** Transforma o jogador em um animal aleatório por 15 segundos.
    -   **Poção do Pânico:** Emite uma aura que faz NPCs próximos fugirem de medo.
-   👻 **Poção "Doce ou Travessura":** Uma poção especial com 7 resultados aleatórios:
    -   **Doces (Bons):** Ganhar colete, ganhar vida, ganhar Moedas de Halloween ou ganhar um chocolate.
    -   **Travessuras (Ruins):** Cair (ragdoll), ficar bêbado ou pegar fogo.

## 🛠️ Tecnologias Utilizadas

| Tecnologia | Propósito |
| :--- | :--- |
| **Lua (vRP)** | Lógica principal do script (server-side e client-side) |
| **FiveM API** | Funções nativas para interagir com o jogo (marcadores, animações, etc.) |
| **vRP Framework** | Gerenciamento de inventário, permissões e dados do jogador |
| **Git & GitHub** | Controle de versão e hospedagem do código |

## 🚀 Começando

Para colocar este projeto em funcionamento no seu servidor vRP, siga os passos abaixo.

### Pré-requisitos

-   Um servidor FiveM funcional.
-   Framework **vRP** ou **vRPex** instalada e configurada.

### Instalação e Configuração

1.  **Clone o repositório:**
    ```bash
    git clone [https://github.com/anaritazevedo/nodus_halloween.git](https://github.com/anaritazevedo/nodus_halloween.git)    
    ```
    *Ou apenas baixe o .zip e extraia.* 

2.  **Mova a pasta do script:**
    -   Coloque a pasta `nodus_halloween` dentro da sua pasta `resources` do servidor.

3.  **Adicione os Itens (CRÍTICO):**
    -   Abra o arquivo `itens.txt` fornecido.
    -   Copie **todo** o conteúdo dele.
    -   Cole o conteúdo dentro do seu arquivo principal de configuração de itens do vRP (geralmente localizado em `vrp/cfg/item/`).

4.  **Integre a Lógica de Uso (CRÍTICO):**
    -   Abra o arquivo `lógica do inventario.txt`.
    -   Copie o código Lua de dentro dele.
    -   Cole esse código no arquivo do seu inventário vRP que gerencia o **uso** dos itens (geralmente em `vrp/modules/inventory.lua` ou um arquivo similar que lide com a função de usar itens).
    -   *Este passo é essencial para que as poções funcionem ao serem usadas.*

5.  **Inicie o Script:**
    -   Adicione a linha abaixo ao seu arquivo `server.cfg` (preferencialmente após a vRP):
    ```cfg
    ensure nodus_halloween
    ```

6.  **Reinicie o servidor** e teste com o comando `/playHalloween` (precisa de permissão "Admin").

## 📂 Estrutura de Arquivos

.
├── .gitignore
├── README.md               # Este arquivo de instruções
├── fxmanifest.lua          # Manifesto do resource
├── server.lua              # Lógica do lado do servidor (recompensas, comandos)
├── client.lua              # Lógica do lado do cliente (pistas, poções, marcadores)
├── itens.txt               # Definição dos itens para adicionar ao vRP
├── lógica do inventario.txt # Bloco de código para integrar ao uso de itens do vRP

## 🤝 Como Contribuir

Contribuições são o que tornam a comunidade de código aberto um lugar incrível para aprender, inspirar e criar. Qualquer contribuição que você fizer será **muito apreciada**.

1.  Faça um Fork do Projeto
2.  Crie sua Feature Branch (`git checkout -b feature/AmazingFeature`)
3.  Faça o Commit de suas alterações (`git commit -m 'Add some AmazingFeature'`)
4.  Faça o Push para a Branch (`git push origin feature/AmazingFeature`)
5.  Abra um Pull Request

## ⚖️ Licença

Distribuído sob a Licença MIT.

## 👤 Autora

**Ana Rita Azevedo**

-   [GitHub: @anaritazevedo](https://github.com/anaritazevedo)
-   Sinta-se à vontade para entrar em contato!


---

