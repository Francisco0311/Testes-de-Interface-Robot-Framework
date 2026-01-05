# Desafio QA: Automação de Interface com Robot Framework 🤖

Este repositório contém os testes automatizados de interface (UI) para o site [SauceDemo](https://www.saucedemo.com/), desenvolvidos como parte do processo seletivo para a vaga de QA.

## 🚀 Tecnologias Utilizadas
* **Linguagem:** Python 3.10+
* **Framework:** Robot Framework
* **Biblioteca:** SeleniumLibrary
* **CI/CD:** GitHub Actions

## 📋 Cenários de Teste (BDD)
Os testes foram implementados seguindo o formato BDD (Behavior Driven Development):
1. **Login com Sucesso:** Valida o acesso à área logada com um usuário válido.
2. **Checkout Completo:** Valida o fluxo de adicionar um produto ao carrinho e finalizar a compra.

## 🛠️ Como Executar Localmente

### Pré-requisitos
* Python instalado (adicione ao PATH).
* Google Chrome instalado.

### Instalação
1. Clone este repositório.testeCICD
2. No terminal, instale as dependências:
   ```bash
   pip install robotframework robotframework-seleniumlibrary
