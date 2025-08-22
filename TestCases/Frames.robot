*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${browser}    chrome
${url}    https://selectorshub.com/iframe-scenario/


*** Test Cases ***
LoginTest
    #create webdriver    Chrome executable_path="C:\Users\ashut\Downloads\chrome-win64\chrome-win64\chromedriver.exe
    open browser    ${url}    ${browser}
    Maximize Browser Window
    Set Selenium Implicit Wait    10 seconds

#    ${"Frame1"}    set variable    xPath://iframe[@id='pact1']

    Select Frame    id=pact1
    Input Text    id=inp_val    abc

    Select Frame    id=pact2
    Input Text    id=jex    xyz

    Select Frame    id=pact3
    Input Text    id=glaf    ash

    Capture Page Screenshot
    Sleep    5 seconds
    Close Browser

*** Keywords ***
