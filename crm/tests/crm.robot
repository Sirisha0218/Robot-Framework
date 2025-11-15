*** Settings ***
Library     SeleniumLibrary
Resource    ../resources/common.robot
Resource    ../resources/Page objects/newcustomer.robot

Documentation   Test suite is about CRM application features

*** Test Cases ***
Log in and Add customer
    [Documentation]    Logging in and creating a new customer
    [Tags]             smoke    regression      1001
    Begin Web Test
    Login with valid credentials
    Add a new customer
    Fill in the customer form
    Submit customer form
    End Web Test

User should be able to cancel customer creation after filling the form
    [Documentation]    Logging in and creating a new customer
    [Tags]             smoke    regression      1001
    Begin Web Test
    Login with valid credentials
    Add a new customer
    Fill in the customer form
    Cancel addition of new customer
