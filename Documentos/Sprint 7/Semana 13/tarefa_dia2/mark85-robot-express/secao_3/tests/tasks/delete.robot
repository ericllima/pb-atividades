*** Settings ***
Documentation    Cenários de testes de atualização de tarefas

Resource    ../../resources/base.resource

Test Setup    Start Session
Test Teardown    Take Screenshot

*** Test Cases ***
Deve poder deletar uma tarefa indesejada
    [Tags]    task_done

    ${data}    Get Fixtures    tasks    delete

    #Clean User From Database    ${data}[user][email]
    #Insert User Into Database    ${data}[user]
    Reset User From Database    ${data}[user]

    #POST A User Session    ${data}[user]
    #POST A New Task    ${data}[task]
    Create A New Task From API    ${data}

    Submit login form    ${data}[user]
    User Should Be Logged In    ${data}[user][name]

    Request Removal    ${data}[task][name]
    Task Should Be Not Exist    ${data}[task][name]
