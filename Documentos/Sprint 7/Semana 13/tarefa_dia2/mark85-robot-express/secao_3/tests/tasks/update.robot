*** Settings ***
Documentation    Cenários de testes de atualização de tarefas

Resource    ../../resources/base.resource

Test Setup    Start Session
Test Teardown    Take Screenshot

*** Test Cases ***
Deve poder marcar uma tarefa como concluída
    [Tags]    task_done

    ${data}    Get Fixtures    tasks    done

    Clean User From Database    ${data}[user][email]
    Insert User Into Database    ${data}[user]

    POST A User Session    ${data}[user]
    POST A New Task    ${data}[task]

    #Submit login form    ${data}[user]
    #User Should Be Logged In    ${data}[user][name]
    Do Login    ${data}[user]

    Mark Taks As Completed    ${data}[task][name]
    Task Should Be Completed    ${data}[task][name]
