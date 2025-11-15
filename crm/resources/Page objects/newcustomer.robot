*** Settings ***
Library     SeleniumLibrary

Documentation     This file contains keywords and locators for adding a new customer

*** Variables ***
${ADDNEWCUSTOMER_LINK}                  id=new-customer
${ADDNEWCUSTOMER_PAGE_TITLE}            Add Customer
${ADDNEWCUSTOMER_EMAILFIELD}            xpath=//*[@id="EmailAddress"]
${ADDNEWCUSTOMER_EMAIL_VALUE}           testcustomer1@robotframework.com
${ADDNEWCUSTOMER_FIRSTNAME_FIELD}       id=FirstName
${ADDNEWCUSTOMER_FIRSTNAME_VALUE}       Jane
${ADDNEWCUSTOMER_LASTNAME_FIELD}        id=LastName
${ADDNEWCUSTOMER_LASTNAME_VALUE}        White
${ADDNEWCUSTOMER_CITY_FIELD}            xpath=//*[@id="City"]
${ADDNEWCUSTOMER_CITY_VALUE}            Dallas
${ADDNEWCUSTOMER_STATE_DROPDOWN}        xpath=//*[@id="StateOrRegion"]
${ADDNEWCUSTOMER_STATE_VALUE}           TX
${ADDNEWCUSTOMER_GENDER_RADIO_NAME}     gender
${ADDNEWCUSTOMER_GENDER_RADIO_VALUE}    female
${ADDNEWCUSTOMER_SUBMIT_BUTTON}         xpath=//*[@id="loginform"]/div/div/div/div/form/button
${ADDNEWCUSTOMER_SUCCESSMESSAGE}        Success! New customer added.
${ADDNEWCUSTOMER_CANCEL_LINK}           //*[@id="loginform"]/div/div/div/div/form/a
${ADDNEWCUSTOMER_HOME_PAGE}             Our Happy Customers

*** Keywords ***
Add a new customer
    click link      ${ADDNEWCUSTOMER_LINK}
    wait until page contains    ${ADDNEWCUSTOMER_PAGE_TITLE}
    sleep           3s

Fill in the customer form
    input text      ${ADDNEWCUSTOMER_EMAILFIELD}         ${ADDNEWCUSTOMER_EMAIL_VALUE}
    input text      ${ADDNEWCUSTOMER_FIRSTNAME_FIELD}       ${ADDNEWCUSTOMER_FIRSTNAME_VALUE}
    input text      ${ADDNEWCUSTOMER_LASTNAME_FIELD}        ${ADDNEWCUSTOMER_LASTNAME_VALUE}
    input text      ${ADDNEWCUSTOMER_CITY_FIELD}            ${ADDNEWCUSTOMER_CITY_VALUE}
    select from list by value    ${ADDNEWCUSTOMER_STATE_DROPDOWN}     ${ADDNEWCUSTOMER_STATE_VALUE}
    select radio button    ${ADDNEWCUSTOMER_GENDER_RADIO_NAME}      ${ADDNEWCUSTOMER_GENDER_RADIO_VALUE}

Submit customer form
    click button                ${ADDNEWCUSTOMER_SUBMIT_BUTTON}
    wait until page contains    ${ADDNEWCUSTOMER_SUCCESSMESSAGE}

Cancel addition of new customer
    click link                  ${ADDNEWCUSTOMER_CANCEL_LINK}
    wait until page contains    ${ADDNEWCUSTOMER_HOME_PAGE}