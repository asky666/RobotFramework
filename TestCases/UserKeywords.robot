*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${browser}    chrome
${url}    https://opensource-demo.orangehrmlive.com/


*** Test Cases ***
TC1 Launch Browser Without Params
    LaunchBrowser
    Set Selenium Implicit Wait    10 seconds

    ${"LoginBtn"}    set variable    xPath://button[normalize-space()='Login']
    ${"Uname"}    set variable   Xpath://input[@placeholder='Username']
    ${"Pwd"}    set variable    Xpath://input[@placeholder='Password']

    Wait Until Element Is Visible    ${"Uname"}

    Input Text    ${"Uname"}    Admin
    Input Password     ${"Pwd"}    admin123
    Click Element  ${"LoginBtn"}
    Element Should Be Visible  Xpath://img[@alt='client brand banner']  timeout=5
    Close Browser

TC2 Launch Browser With     Params
    LaunchBrowser1    ${url}    ${browser}
    Set Selenium Implicit Wait    10 seconds

    ${"LoginBtn"}    set variable    xPath://button[normalize-space()='Login']
    ${"Uname"}    set variable   Xpath://input[@placeholder='Username']
    ${"Pwd"}    set variable    Xpath://input[@placeholder='Password']

    Wait Until Element Is Visible    ${"Uname"}
    
    Input Text    ${"Uname"}    Admin
    Input Password     ${"Pwd"}    admin123
    Click Element  ${"LoginBtn"}
    Element Should Be Visible  Xpath://img[@alt='client brand banner']  timeout=5
    Close Browser

*** Keywords ***
launchBrowser
    open browser    ${url}    ${browser}
    Maximize Browser Window

launchBrowser1
    [Arguments]    ${Appurl}    ${Appbrowser}
    open browser    ${Appurl}    ${Appbrowser}
    Maximize Browser Window