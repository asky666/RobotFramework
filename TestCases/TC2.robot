*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${browser}    chrome
${url}    https://opensource-demo.orangehrmlive.com/


*** Test Cases ***
LoginTest
    #create webdriver    Chrome executable_path="C:\Users\ashut\Downloads\chrome-win64\chrome-win64\chromedriver.exe
    open browser    ${url}    ${browser}
    Maximize Browser Window
    Set Selenium Speed    3 seconds

    ${"LoginBtn"}    set variable    xPath://button[normalize-space()='Login']
    ${"Uname"}    set variable   Xpath://input[@placeholder='Username']
    ${"Pwd"}    set variable    Xpath://input[@placeholder='Password']

    Wait Until Element Is Visible    ${"Uname"}
    Element Should Be Visible    ${"LoginBtn"}
    Element Should Be Enabled    ${"LoginBtn"}
    
    Input Text    ${"Uname"}    Admin
    Input Password     ${"Pwd"}    admin123
    Click Element  ${"LoginBtn"}
    Sleep    5 seconds
    Element Should Be Visible  Xpath://img[@alt='client brand banner']  timeout=5
    Close Browser

*** Keywords ***
