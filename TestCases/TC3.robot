*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${browser}    chrome
${url}    https://the-internet.herokuapp.com/javascript_alerts


*** Test Cases ***
LoginTest
    #create webdriver    Chrome executable_path="C:\Users\ashut\Downloads\chrome-win64\chrome-win64\chromedriver.exe
    open browser    ${url}    ${browser}
    Maximize Browser Window
    Set Selenium Implicit Wait    10 seconds

    ${"ClickJSAlertBtn"}    set variable    xPath://button[normalize-space()='Click for JS Alert']
    
    Click Button    ${"ClickJSAlertBtn"}
    Sleep    5 seconds
    Handle Alert    Accept
    Sleep    5 seconds
    Close Browser

*** Keywords ***
