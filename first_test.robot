*** Settings ***
Documentation    Test Case Login on Homepage
Library          SeleniumLibrary
Library          Screenshot
Resource         resources.robot

*** Test Cases ***
#Membuka browser
Open the browser
    Open the browser with wanted url
    Validates browser web ordering
    Sleep    20s

Click continue without input name and phone
    Validates Continue without Input Name or phone
    Sleep    20s

Input Name
    Validates Input Name
    Sleep    20s

Click Category from Order page
    Validates Click Category
    Sleep    20s

Click Category from Dropdown
    Validates Click Dropdown Category
    Sleep    20s

Click Category from Dropdown List
    Validates Click Category from dropdown
    Sleep    20s

Add Item to Order
    Validates Click Item
    Sleep    20s

Add Quantity Item to Order
    Validates Add Quantity
    Sleep    20s

Add Item Notes to Order
    Validates Input Notes
    Sleep    20s

Click Item Add to Order
    Validates Click Add to Order
    Sleep    20s

Checkout Order to Payment Page
    Validates Click Button Check Order
    Sleep    20s

Click Edit Item
    Validates Edit Item
    Sleep    20s

Click Submit Changes
    Validates Submit Edit Item
    Sleep    20s

Click Process Order
    Validates Process Order
    Sleep    20s

Click Confirm Process Order
    Validates Confirmation Process Order
    Sleep    20s

Click Submit Pay Now
    Validates Submit Pay Now
    Sleep    20s
    
Click Choose Payment Method
    Validates Choose Payment Method
    Sleep    20s

Click Payment At Cashier
    Validates Choose Payment At Cashier
    Sleep    20s

Click Confirm Payment
    Validates Confirm Payment
    Sleep    20s

Payment to Cashier Page
    Validates Payment to Cashier
    Sleep    60s

*** Test Cases ***
#Membuka browser
Open the browser
    Open the browser with wanted url
    Validates browser web ordering