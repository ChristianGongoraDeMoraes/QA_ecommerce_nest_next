*** Settings ***
Library  SeleniumLibrary

*** Variables ***
${URL}    http://localhost:3000/login
${LOGIN_EMAIL}    jhonwick@hotmail.com
${LOGIN_SENHA}    dfsioughiuodfsgh@Csdfd123

${INPUT_LOGIN_EMAIL}    //*[@id="email"]
${INPUT_LOGIN_SENHA}    //*[@id="password"]
${BUTTON_LOGIN}    //button[contains(text(),"Login")]

*** Keywords ***
abrir navegador
    Open Browser      url=${URL}    browser=chrome
logar    
    Input Text    locator=${INPUT_LOGIN_EMAIL}    text=${LOGIN_EMAIL}
    Input Text    locator=${INPUT_LOGIN_SENHA}    text=${LOGIN_SENHA}
    Click Element    locator=${BUTTON_LOGIN}    
    Wait Until Element Contains    locator=//div[contains(text(),"gato")]   text=gato

*** Test Cases ***
REGISTER_TESTE1:
    abrir navegador
    logar
