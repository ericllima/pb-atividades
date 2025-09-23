*** Settings ***

Library    libs/database.py
Library    Browser
Library    JSONLibrary

#*** Variables ***
#${BASE_URL}    http://localhost:3000

Resource    env.resource

Resource    pages/components/Notice.resource
Resource    pages/components/Alert.resource
Resource    pages/components/Header.resource

Resource    pages/SignupPage.resource
Resource    pages/LoginPage.resource
Resource    pages/TaskCreatePage.resource
Resource    pages/TasksPage.resource

Resource    services.resource

*** Keywords ***
Start Session
    New Browser    browser=${BROWSER}    headless=False
    New Page    ${BASE_URL}

#Short password
#    [Arguments]    ${short_pass}
#
#    ${user}    Create Dictionary
#        ...    name=${EMPTY}
#        ...    email=${EMPTY}
#        ...    password=${short_pass}
#
#        Go To Signup Page
#        Submit Signup Form    ${user}
#
#        Alert Should Be    Informe uma senha com pelo menos 6 digitos

Get Fixtures
    [Arguments]    ${file_name}    ${scenario}

    ${data}    Load Json From File
    ...    ${EXECDIR}/resources/fixtures/${file_name}.json
    ...    encoding=utf-8
    
    RETURN    ${data}[${scenario}]

Reset user from database
    [Arguments]    ${user}

    Clean User From Database    ${user}[email]
    Insert User Into Database    ${user}

Create a new task from API
    [Arguments]    ${data}

    POST A User Session    ${data}[user]
    POST A New Task    ${data}[task]

Do Login
    [Arguments]    ${user}

    Submit Login Form    ${user}
    User Should Be Logged In    ${user}[name]