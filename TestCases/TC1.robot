*** Settings ***
Library     SeleniumLibrary

*** Variables ***



*** Test Cases ***
LoginTest
    #create webdriver    Chrome executable_path="C:\Users\ashut\Downloads\chrome-win64\chrome-win64\chromedriver.exe
    open browser    https://opensource-demo.orangehrmlive.com/  Chrome
    Wait Until Element Is Visible    Xpath://input[@placeholder='Username']
    Input Text  Xpath://input[@placeholder='Username']  Admin
    Input Password  Xpath://input[@placeholder='Password']  admin123
    Click Element  Xpath://button[normalize-space()='Login']
    Sleep    5 seconds
    Element Should Be Visible  Xpath://img[@alt='client brand banner']  timeout=5
    Close Browser

*** Keywords ***
