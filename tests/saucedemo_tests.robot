*** Settings ***
Resource         ../resources/keywords.resource
Test Teardown    Close Browser

*** Test Cases ***
Cenário: Fluxo Completo de Login e Compra no SauceDemo
    Dado que eu acesso o site SauceDemo
    Quando eu realizo o login com o usuário "standard_user" e senha "secret_sauce"
    Então o login deve ser realizado com sucesso
    E eu adiciono um produto ao carrinho e finalizo a compra
    Então a compra deve ser finalizada com a mensagem "Thank you for your order!"
