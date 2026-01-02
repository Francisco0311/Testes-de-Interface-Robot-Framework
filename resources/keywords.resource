*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}                  https://www.saucedemo.com
${BROWSER}              chrome
${USER_INPUT}           id:user-name
${PASS_INPUT}           id:password
${LOGIN_BUTTON}         id:login-button

${PRODUCT_HEADER}       class:title
${ADD_TO_CART}          id:add-to-cart-sauce-labs-backpack
${CART_LINK}            class:shopping_cart_link
${CHECKOUT_BUTTON}      id:checkout
${FIRST_NAME}           id:first-name
${LAST_NAME}            id:last-name
${POSTAL_CODE}          id:postal-code
${CONTINUE_BUTTON}      id:continue
${FINISH_BUTTON}        id:finish
${SUCCESS_HEADER}       class:complete-header

*** Keywords ***
Dado que eu acesso o site SauceDemo
    ${options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions( )    sys, selenium.webdriver
    ${prefs}=    Create Dictionary    credentials_enable_service=${False}    profile.password_manager_enabled=${False}    profile.password_manager_leak_detection=${False}
    Call Method    ${options}    add_experimental_option    prefs    ${prefs}
    
    Call Method    ${options}    add_argument    --no-sandbox
    Call Method    ${options}    add_argument    --disable-dev-shm-usage
    Call Method    ${options}    add_argument    --disable-blink-features\=AutomationControlled
    
    Open Browser    ${URL}    ${BROWSER}    options=${options}
    Maximize Browser Window
    Set Selenium Speed    0.5 seconds

Quando eu realizo o login com o usuário "${username}" e senha "${password}"
    Wait Until Element Is Visible    ${USER_INPUT}    10s
    Input Text      ${USER_INPUT}    ${username}
    Input Password  ${PASS_INPUT}    ${password}
    Click Button    ${LOGIN_BUTTON}

Então o login deve ser realizado com sucesso
    Wait Until Element Is Visible    ${PRODUCT_HEADER}    10s
    Element Should Be Visible        ${PRODUCT_HEADER}

E eu adiciono um produto ao carrinho e finalizo a compra
    # Adicionar ao carrinho
    Wait Until Element Is Visible    ${ADD_TO_CART}    10s
    Click Button                     ${ADD_TO_CART}
    
    # Ir para o carrinho
    Click Element                    ${CART_LINK}
    
    # Checkout
    Wait Until Element Is Visible    ${CHECKOUT_BUTTON}    10s
    Click Button                     ${CHECKOUT_BUTTON}
    
    # Dados de entrega
    Wait Until Element Is Visible    ${FIRST_NAME}    10s
    Input Text                       ${FIRST_NAME}     Francisco
    Input Text                       ${LAST_NAME}      Candidato
    Input Text                       ${POSTAL_CODE}    01001000
    Click Button                     ${CONTINUE_BUTTON}
    
    # Finalizar
    Wait Until Element Is Visible    ${FINISH_BUTTON}    10s
    Click Button                     ${FINISH_BUTTON}

Então a compra deve ser finalizada com a mensagem "${mensagem_esperada}"
    Wait Until Element Is Visible    ${SUCCESS_HEADER}    10s
    Element Text Should Be           ${SUCCESS_HEADER}    ${mensagem_esperada}

