*** Settings ***
Documentation    Test Case Login on Homepage
Resource         redources_android_fnb.robot

*** Test Cases ***
Open the application
    Open Test Application
    Sleep    10s

Input username and password
    Validates Input Username and Password
    Sleep    10s

Select branch
    Validates Select Branch
    Sleep    10s

Manual Clock In
    Validates Input Pin Page
    Validates Clock In Page
    Validates Input Pin Clock in    000000
    Sleep    10s

Manual Pin Absence
    Validates Input Pin Page
    Validates Input Pin After Clock in    000000
    Sleep    10s

Select Table for Order
    Validates Type Order Page
    Validates Select Table    01
    Sleep    10s

Input Number of Guests
    Validates Input Guest Number    2
    Sleep    10s

Select Category
    Validates Click Category    Dessert
    Sleep    10s

Select Item
    Validates Add Item    Coco Banana Fritter
    Sleep    10s

Click Back Order Page
    Validates Back Page
    Sleep    10s

Select Category 2
    Validates Click Category    Fruity Ice Blended
    Sleep    10s

Select Item 2
    Validates Add Item    Choco Delight
    Sleep    10s

Confirm Order
    Validates Go to Order Detail
    Sleep    10s

Print Order
    Validates Click Button Print Order
    Sleep    10s

Add discount bill
    Validates Click Discount
    Validates Add Discount Bill    Discount Member
    Sleep    5s
    Validates Discount Applied    Discount Member
    Sleep    5s

Go to payment page
    Validates Click Choose Payment Method
    Sleep    10s

Exact Payment
    Validates Click Exact Payment
    Sleep     10s

Payment
    Validates Click Pay Now
    Sleep    10s

Payment Success
    Validates Payment Success Page
    Sleep    10s

Print Receipt
    Validates Print Receipt
    Sleep    10s

Close Table
    Validates Close Table
    Sleep    10s



    











