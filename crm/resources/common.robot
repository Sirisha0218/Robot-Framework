*** Settings ***
Library             SeleniumLibrary
Documentation       Common keywords for the test suites of CRM


*** Variables ***
${BROWSER}           chrome
${URL}               https://automationplayground.com/crm/
${HOMPEPAGE_TITLE}   Customers Are Priority One!
${SIGNIN_LINK}       id=SignIn
${LOGINPAGE_TITLE}   Login
${LOGIN_EMAIL}                  admin@robotframework.com
${LOGIN_PASSWORD}               Strongpassword!
${LOGINPAGE_EMAILFIELD}         id=email-id
${LOGINPAGE_PASSWORDFIELD}      xpath=//*[@id="password"]
${LOGINPAGE_SUBMIT}             id=submit-id
${LOGINPAGE_LOGINSUCCESSTEXT}   Our Happy Customers

*** Keywords ***
Begin Web Test
    open browser        ${URL}      ${BROWSER}
    wait until page contains        ${HOMPEPAGE_TITLE}
    click link          ${SIGNIN_LINK}
    wait until page contains        ${LOGINPAGE_TITLE}

Login with valid credentials
    input text      ${LOGINPAGE_EMAILFIELD}       ${LOGIN_EMAIL}
    input text      ${LOGINPAGE_PASSWORDFIELD}    ${LOGIN_PASSWORD}
    click button    ${LOGINPAGE_SUBMIT}
    wait until page contains    ${LOGINPAGE_LOGINSUCCESSTEXT}

End Web Test
    close all browsers