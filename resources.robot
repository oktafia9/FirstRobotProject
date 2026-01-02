*** Settings ***

Library              SeleniumLibrary
Library              OperatingSystem
Library              String
Library              Collections

*** Variables ***

${webScanQR}      https://order.hellobill.co.id/d5bcc8a1-5fe9-4ea5-8e3e-7c67b5d3cc46
${CustomerName}   //input[@name='name']
${PhoneNumber}    //input[@name='phone']
${buttonContinue}    //button[text()='Continue']
${categoryDessert}    //button[@type='button' and .//span[text()='Dessert']]
${dropdownCategory}    //button[@aria-label='Show category list view']
${categoryFruityIceBlended}    //button[.//h3[text()='Fruity Ice Blended']]
${addItemChocoDelight}    //div[contains(@class, 'cursor-pointer') and .//span[text()='Choco Delight']]
${addQuantity}    //button[@aria-label='Increase quantity']
${inputNotes}    //textarea[@placeholder='Add a note for the kitchen']
${buttonAddOrder}    //button[.//span[text()='Add to Order']]
${buttonCheckOrder}    //button[.//span[contains(text(), 'Check Order')]]
${buttonEditItem}    //button[@aria-label='Edit item']
${buttonUpdateChanges}    //button[.//span[text()='Confirm Changes']]
${buttonProcessOrder}    //button[contains(., "Process Order")]
${buttonConfirmProcessOrder}    //button[text()="Process Order"]
${buttonPayNow}    //button[contains(., "Pay Now")]
${buttonChoosePayment}    //button[contains(., "Choose Payment")]
${buttonPayAtCashier}    //button[.//span[text()="Pay at Cashier"]]
${buttonConfirmPayment}    //button[contains(., "Confirm Payment")]
${subtotalPage}    //p[contains(text(), "Please continue go to cashier to pay")]
${receiptPage}    //p[text()="Your receipt is ready below."]
${nameIsRequired}    //p[text()='Name or phone number must be provided']

*** Keywords ***

Open the browser with wanted url
    Open Browser    ${webScanQR}    chrome
    Maximize Browser Window

Validates browser web ordering
    Wait Until Page Contains Element    ${CustomerName}    60s
    Wait Until Page Contains Element    ${PhoneNumber}     60s

Validates Continue without Input Name or phone
    Wait Until Element Is Visible    ${buttonContinue}    30s
    Click Button    ${buttonContinue}
    Wait Until Element Is Visible    ${nameIsRequired}

Validates Input Name
    Input Text            ${CustomerName}        Tiara
    Wait Until Page Contains Element    ${CustomerName}    30s
    Click Button    ${buttonContinue}

# Validates Input Name Null
#     Input Text            ${CustomerName}        null
#     Wait Until Page Contains Element    ${CustomerName}    30s
#     Wait Until 

Validates Click Category
    Wait Until Element Is Visible    ${categoryDessert}    20s
    Click Button    ${categoryDessert}

Validates Click Dropdown Category
    Wait Until Element Is Visible    ${dropdownCategory}    20s
    Click Button    ${dropdownCategory}

Validates Click Category from dropdown
    Wait Until Element Is Visible    ${categoryFruityIceBlended}    30s
    Click Button    ${categoryFruityIceBlended}

Validates Click Item
    Wait Until Element Is Visible    ${addItemChocoDelight}    30s
    Click Element        ${addItemChocoDelight}

Validates Add Quantity
    Wait Until Element Is Visible    ${addQuantity}
    Click Button    ${addQuantity}

Validates Input Notes
    Wait Until Element Is Visible    ${inputNotes}
    Input Text    ${inputNotes}    Extra Ice
    
Validates Click Add to Order
    Wait Until Element Is Visible    ${buttonAddOrder}
    Click Button    ${buttonAddOrder}

Validates Click Button Check Order
    Wait Until Element Is Visible    ${buttonCheckOrder}
    Click Button    ${buttonCheckOrder}

Validates Edit Item
    Wait Until Element Is Visible    ${buttonEditItem}
    Click Button    ${buttonEditItem}
    Wait Until Element Is Visible    ${inputNotes}
    Input Text    ${inputNotes}    Extra Ice, Less Sugar

Validates Submit Edit Item
    Wait Until Element Is Visible    ${buttonUpdateChanges}
    Click Button    ${buttonUpdateChanges}

Validates Process Order
    Wait Until Element Is Visible    ${buttonProcessOrder}
    Click Button    ${buttonProcessOrder}

Validates Confirmation Process Order
    Wait Until Element Is Visible    ${buttonConfirmProcessOrder}
    Click Button    ${buttonConfirmProcessOrder}

Validates Submit Pay Now
    Wait Until Element Is Visible    ${buttonPayNow}
    Click Button    ${buttonPayNow}

Validates Choose Payment Method
    Wait Until Element Is Visible    ${buttonChoosePayment}
    Click Button    ${buttonChoosePayment}

Validates Choose Payment At Cashier
    Wait Until Element Is Visible    ${buttonPayAtCashier}
    Click Button    ${buttonPayAtCashier}

Validates Confirm Payment
    Wait Until Element Is Visible    ${buttonConfirmPayment}
    Click Button    ${buttonConfirmPayment}

Validates Payment to Cashier
    Wait Until Element Is Visible    ${subtotalPage}




    









