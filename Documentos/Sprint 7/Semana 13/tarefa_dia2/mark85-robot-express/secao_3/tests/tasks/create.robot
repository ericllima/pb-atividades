*** Settings ***
Documentation    Cenários de cadastro de tarefas

Library    JSONLibrary

Resource    ../../resources/base.resource

Test Setup    Start Session
Test Teardown    Take Screenshot

*** Test Cases ***
Deve poder cadastar uma nova tarefa
    [Tags]    critical
    
    ${data}    Get Fixtures    tasks    create

#    ${data}    Load Json From File
#    ...    ${EXECDIR}/resources/fixtures/tasks.json
#    ...    encoding=utf-8

    Clean User From Database    ${data}[user][email]
    Insert User Into Database    ${data}[user]

    Submit login form    ${data}[user]
    User Should Be Logged In    ${data}[user][name]

    Go To Task Form
    Submit Task Form    ${data}[task]

    Task Should Be Resgistered    ${data}[task][name]
    
    #Log    ${data}

Não deve cadastrar tarefa com nome duplicado
    [Tags]    dup

    ${data}    Get Fixtures    tasks    duplicate

    Clean User From Database    ${data}[user][email]
    Insert User Into Database    ${data}[user]

    Create A New Task From API    ${data}
    
    #Post a user session    ${data}[user]
    #POST a new task    ${data}[task]

    Submit login form    ${data}[user]
    User Should Be Logged In    ${data}[user][name]

    Go To Task Form
    Submit Task Form    ${data}[task]

    #Go To Task Form
    #Submit Task Form    ${data}[task]

    Notice Should Be    Oops! Tarefa duplicada.

Nãp deve casdastrar uma nova tarefa quando atinge o limite de tags
    [Tags]    tags_limit

    ${data}    Get Fixtures    tasks    tags_limit

    Clean User From Database    ${data}[user][email]
    Insert User Into Database    ${data}[user]

    Submit login form    ${data}[user]
    User Should Be Logged In    ${data}[user][name]

    Go To Task Form
    Submit Task Form    ${data}[task]

    Notice Should Be    Oops! Limite de tags atingido.
