*** Settings ***
Library           Selenium2Library
Library           Collections
Library           String


*** Test Cases ***
#Bejelentkezés és hitelesítés
#Bejelentkezés érvényes adatokkal
#Bejelentkezés érvénytelen adatokkal
#Üres mezők ellenőrzése
#Kijelentkezés

Valid Login John
    Open Browser    https://demo.testim.io/    firefox
    Click Element    xpath=//*[@id="app"]/div/header/div/div[2]/ul/li/button
    Input Text      xpath=//*[@id="login"]/div[1]/input    standard_user
    Input Text      xpath=//*[@id="login"]/div[2]/input    secret_sauce
    Click Element    xpath=//*[@id="app"]/div/section[3]/div/div[2]/div/nav/button[2]
    Element Should Contain    xpath=//*[@id="app"]/div/header/div/div[2]/ul/div/button    HELLO, JOHN

Valid Login Standard_User
    Open Browser    https://demo.testim.io/    firefox
    Click Element    xpath=//*[@id="app"]/div/header/div/div[2]/ul/li/button
    Input Text      xpath=//*[@id="login"]/div[1]/input    standard_user
    Input Text      xpath=//*[@id="login"]/div[2]/input    secret_sauce
    Click Element    xpath=//*[@id="app"]/div/section[3]/div/div[2]/div/nav/button[2]
    Element Should Contain    xpath=//*[@id="app"]/div/header/div/div[2]/ul/div/button    HELLO, STANDARD_USER

Invalid Login
    Open Browser    https://demo.testim.io/    firefox
    Click Element    xpath=//*[@id="app"]/div/header/div/div[2]/ul/li/button
    Input Text      xpath=//*[@id="login"]/div[1]/input    1234
    Input Text      xpath=//*[@id="login"]/div[2]/input    1234
    Click Element    xpath=//*[@id="app"]/div/section[3]/div/div[2]/div/nav/button[2]
    Page Should Contain    class=error-message-container

Empty Fields Check
    Open Browser    https://demo.testim.io/    firefox
    Click Element    xpath=//*[@id="app"]/div/header/div/div[2]/ul/li/button
    Element Should Contain    xpath=//*[@id="login"]/div[1]/input    ${EMPTY}
    Element Should Contain    xpath=//*[@id="login"]/div[2]/input    ${EMPTY}
    Sleep   2s
    Click Element    xpath=//*[@id="app"]/div/section[3]/div/div[2]/div/nav/button[2]
    Element Should Contain    xpath=//*[@id="login"]/div[2]/span[3]    Password is a required field.

Logout
    Open Browser    https://demo.testim.io/    firefox
    Click Element    xpath=//*[@id="app"]/div/header/div/div[2]/ul/li/button
    Input Text      xpath=//*[@id="login"]/div[1]/input    standard_user
    Input Text      xpath=//*[@id="login"]/div[2]/input    secret_sauce
    Click Element    xpath=//*[@id="app"]/div/section[3]/div/div[2]/div/nav/button[2]
    Element Should Contain    xpath=//*[@id="app"]/div/header/div/div[2]/ul/div/button    HELLO, JOHN
    Click Element    xpath=//*[@id="app"]/div/header/div/div[2]/ul/div/button
    Click Element    xpath=//*[@id="app"]/div/header/div/div[2]/ul/div/ul
    Element Should Contain    xpath=//*[@id="app"]/div/header/div/div[2]/ul/li/button    LOG IN