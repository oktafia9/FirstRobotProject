*** Settings ***

Documentation        A resource file with reusable keywords and variables
...
...                  The system specified keywords created here from our own domain specific language
...                  The utilized keywords provided by the imported selenium library
Library              OperatingSystem
Library              String
Library              Collections
Library              AppiumLibrary

*** Variables ***
${ANDROID_AUTOMATION_NAME}    UIAutomator2
${ANDROID_APP}                /Users/oktafiasutanti/Downloads/fnb-debug-v2.14.5-456-release candidate.apk
${ANDROID_PLATFORM_NAME}      Android
${ANDROID_DEVICENAME}         220333QAG
${APPIUM SERVER URL}          http://127.0.0.1:4723
${WAIT_TIME_OUT}              20
${AUTO_GRANT_PERMISSIONS}     true
${inputUsername}              //android.widget.EditText[@resource-id="com.hellobill.fnblite.dev:id/etUsername"]
${inputPassword}              //android.widget.EditText[@resource-id="com.hellobill.fnblite.dev:id/etPassword"]
${buttonLogin}               //android.widget.Button[@resource-id="com.hellobill.fnblite.dev:id/btnLogin"]
${branchDemoEventHelloBill}    	//android.widget.TextView[@resource-id="com.hellobill.fnblite.dev:id/tvBranchName" and @text="Demo Event HelloBIll"]
${prosessSync}    //android.widget.TextView[@resource-id="com.hellobill.fnblite.dev:id/tv_caution"]
${inputPin}    	//android.widget.TextView[@resource-id="com.hellobill.fnblite.dev:id/tvEnterYourPIN"]
${buttonClockIn}    //android.widget.ImageView[@resource-id="com.hellobill.fnblite.dev:id/iv_clock_in_out"]
${pageClockIn}    //android.widget.ImageView[contains(@resource-id, 'iv_clock_in')]
${pinButtonTemplate}    //android.widget.TextView[@resource-id="com.hellobill.fnblite.dev:id/tv{angka}"]
${dineInMenu}    	//android.widget.LinearLayout[@resource-id="com.hellobill.fnblite.dev:id/llDineIn"]
${tableList}    //android.widget.TextView[@resource-id="com.hellobill.fnblite.dev:id/tvTitle" and @text="Dine In"]
${selectTable}    //android.widget.TextView[@resource-id="com.hellobill.fnblite.dev:id/tvTableNumber" and @text="Table %s"]
${inputNumberofGuest}    //android.widget.TextView[@resource-id="com.hellobill.fnblite.dev:id/tv_title" and @text="Number of Customer"]
${inputGuest}    //android.widget.TextView[@text="%s"]
${buttonConfirmInputGuest}    	//android.widget.TextView[@resource-id="com.hellobill.fnblite.dev:id/tvConfirm"]
${dineInOrderPage}    	//android.widget.TextView[@resource-id="com.hellobill.fnblite.dev:id/tvTitle" and @text="Dine in ( Table )"]
${inputCategory}    //android.widget.TextView[@resource-id="com.hellobill.fnblite.dev:id/tvCategoryName" and @text="%s"]
${scrollToFindItem}        android=new UiScrollable(new UiSelector().scrollable(true)).scrollIntoView(new UiSelector().text("%s"))
${addItemToCart}    //android.widget.TextView[@resource-id="com.hellobill.fnblite.dev:id/tvNama" and @text="%s"]
${backOrderPage}    	//android.widget.LinearLayout[@resource-id="com.hellobill.fnblite.dev:id/llActionLeft"]
${goToOrderDetail}    //android.widget.LinearLayout[@resource-id="com.hellobill.fnblite.dev:id/bottom"]
${scrollPrintOrder}    android=new UiScrollable(new UiSelector().scrollable(true)).scrollIntoView(new UiSelector().resourceId("com.hellobill.fnblite.dev:id/btnPrintOrder"))
${buttonPrintOrder}    //android.widget.TextView[@resource-id="com.hellobill.fnblite.dev:id/btnPrintOrder"]
${buttonAddDiscount}    //android.widget.TextView[@resource-id="com.hellobill.fnblite.dev:id/tvDiscount" and @text="Add Discount"]
${addDiscountBill}    	//android.widget.TextView[@resource-id="com.hellobill.fnblite.dev:id/tvDiscountName" and @text="%s"]
${discountApplied}    	//android.widget.TextView[@resource-id="com.hellobill.fnblite.dev:id/tvDiscount" and @text="%s"]
${scrollChoosePayment}   android=new UiScrollable(new UiSelector().scrollable(true)).scrollIntoView(new UiSelector().resourceId("com.hellobill.fnblite.dev:id/btnChoosePaymentMethod"))
${buttonChoosePayment}    //android.widget.Button[@resource-id="com.hellobill.fnblite.dev:id/btnChoosePaymentMethod" and @text="CHOOSE PAYMENT METHOD"]
${buttonExactPayment}    	//android.widget.TextView[@resource-id="com.hellobill.fnblite.dev:id/btnExact"]
${buttonPayNow}    //android.widget.Button[@resource-id="com.hellobill.fnblite.dev:id/btnPayNow"]
${pagePaymentSucess}    //android.widget.TextView[@resource-id="com.hellobill.fnblite.dev:id/tvTitle" and @text="Payment Success"]
${buttonPrintReceipt}    	//android.widget.Button[@resource-id="com.hellobill.fnblite.dev:id/btnPrintReceipt"]
${buttonCloseTable}    	//android.widget.Button[@resource-id="com.hellobill.fnblite.dev:id/btnCloseTable"]
${confirmOK}    //android.widget.Button[@resource-id="android:id/button1" and @text="OK"]

*** Keywords ***
Open Test Application
...   Open Application    ${APPIUM SERVER URL}/wd/hub
        ...    automationName=${ANDROID_AUTOMATION_NAME}
        ...    platformName=${ANDROID_PLATFORM_NAME}
        ...    app=${ANDROID_APP}
        ...    deviceName=${ANDROID_DEVICENAME}
        ...    autoGrantPermissions=${AUTO_GRANT_PERMISSIONS}
        ...    noreset=${True}
        #Set Appium Timeout    ${WAIT_TIME_OUT}
        Sleep    5

Validates Input Username and Password
    Wait Until Element Is Visible    ${inputUsername}    10s
    Wait Until Element Is Visible    ${inputPassword}    10s
    Input Text    ${inputUsername}    hbsupport
    Input Password    ${inputPassword}    Prominensa2014
    Click Element    ${buttonLogin}

Validates Select Branch
    Wait Until Element Is Visible    ${branchDemoEventHelloBill}    30s
    Click Element    ${branchDemoEventHelloBill}
    Sleep    40s

Validates Input Pin Page
    Wait Until Element Is Visible    ${inputPin}

Validates Clock In Page
    Wait Until Element Is Visible    ${buttonClockIn}
    Click Element    ${buttonClockIn}

Validates Input Pin Clock in
    [Arguments]    ${pin}
    [Documentation]    Memasukkan PIN angka demi angka secara dinamis.
    # Mengkonversi PIN (misal: 1234) menjadi list digit
    ${digits}=    Evaluate    list(str('${pin}'))
    FOR    ${number}    IN    @{digits}
        # Mengganti {angka} pada template dengan angka yang sedang diproses
        ${current_locator}=    Replace String    ${pinButtonTemplate}    {angka}    ${number}
        Wait Until Element Is Visible    ${current_locator}    timeout=5s
        Click Element                    ${current_locator}
    END
    Sleep    5s
    ${confirmPrint}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    ${confirmOK}    

    # Jika benar muncul (True), lakukan klik
    IF    ${confirmPrint}
        Click Element    ${confirmOK}
    ELSE
        Log    Pop-up tidak muncul, lanjut ke proses selanjutnya.
    END

Validates Input Pin After Clock in
    [Arguments]    ${pin}
    [Documentation]    Memasukkan PIN angka demi angka secara dinamis.
    # Mengkonversi PIN (misal: 1234) menjadi list digit
    ${digits}=    Evaluate    list(str('${pin}'))
    FOR    ${number}    IN    @{digits}
        # Mengganti {angka} pada template dengan angka yang sedang diproses
        ${current_locator}=    Replace String    ${pinButtonTemplate}    {angka}    ${number}
        Wait Until Element Is Visible    ${current_locator}    timeout=5s
        Click Element                    ${current_locator}
    END

Validates Type Order Page
    Wait Until Element Is Visible    ${dineInMenu}
    Click Element    ${dineInMenu}

Validates Select Table
    Wait Until Element Is Visible    ${tableList}
    [Arguments]    ${no_meja}
    # Mengganti %s dengan argumen ${no_meja}
    ${locator}=    Replace String    ${selectTable}    %s    ${no_meja}
    
    Wait Until Element Is Visible    ${locator}    10s
    Click Element    ${locator}

Validates Input Guest Number
    Wait Until Element Is Visible    ${inputNumberofGuest}
    [Arguments]    ${teks_input}
    # Mengganti %s dengan isi dari argument
    ${locator}=    Replace String    ${inputGuest}    %s    ${teks_input}
    
    Wait Until Element Is Visible    ${locator}    5s
    Click Element    ${locator}

    Click Element    ${buttonConfirmInputGuest}

Validates Order Page
    Wait Until Element Is Visible    ${dineInOrderPage}

Validates Click Category
    [Arguments]    ${category_name}
    # Di sini kita panggil variabel global tadi, lalu isi %s dengan argumen
    ${locator}=    Replace String    ${inputCategory}    %s    ${category_name}
    
    Wait Until Element Is Visible    ${locator}    
    Click Element    ${locator}

Validates Add Item
    [Arguments]    ${nama_item}
    
    # Masukkan nama item ke dalam template XPath (untuk klik yang lebih presisi)
    ${locator_klik}=      Replace String    ${addItemToCart}    %s    ${nama_item}

    # Proses: Scroll otomatis dilakukan oleh UiScrollable saat kita mencoba mencari elemen tersebut
    Wait Until Element Is Visible    ${locator_klik}    20s
    
    # Setelah ketemu (dan muncul di layar), lakukan klik menggunakan XPath agar yakin resource-id nya benar
    Click Element    ${locator_klik}

Validates Back Page
    Click Element    ${backOrderPage}

Validates Go to Order Detail
    Click Element    ${goToOrderDetail}

Validates Click Button Print Order
    # Tunggu dan scroll otomatis ke elemen
    Wait Until Element Is Visible    ${scrollPrintOrder}   
    # Setelah terlihat, lakukan klik
    Click Element    ${buttonPrintOrder}
    Sleep    10s
    ${confirmPrint}=    Run Keyword And Return Status 
    ...    Wait Until Element Is Visible    ${confirmOK} 

    # Jika benar muncul (True), lakukan klik
    IF    ${confirmPrint}
        Click Element    ${confirmOK}
    ELSE
        Log    Pop-up tidak muncul, lanjut ke proses selanjutnya.
    END

Validates Click Discount
    Wait Until Element Is Visible    ${buttonAddDiscount}
    Click Element    ${buttonAddDiscount}

Validates Add Discount Bill
    [Arguments]    ${discount_name}
    # Di sini kita panggil variabel global tadi, lalu isi %s dengan argumen
    ${locator}=    Replace String    ${addDiscountBill}    %s    ${discount_name}
    
    Wait Until Element Is Visible    ${locator}    
    Click Element    ${locator}

Validates Discount Applied
    [Arguments]    ${discount_name}
    # Di sini kita panggil variabel global tadi, lalu isi %s dengan argumen
    ${locator}=    Replace String    ${discountApplied}    %s    ${discount_name}
    
    Wait Until Element Is Visible    ${locator}    

Validates Click Choose Payment Method
    Wait Until Element Is Visible    ${scrollChoosePayment}
    Wait Until Element Is Visible    ${buttonChoosePayment}
    Click Element    ${buttonChoosePayment}

Validates Click Exact Payment
    Wait Until Element Is Visible    ${buttonExactPayment}
    Click Element    ${buttonExactPayment}

Validates Click Pay Now
    Wait Until Element Is Visible    ${buttonPayNow}

    # 2. Ambil status atribut 'enabled'
    ${status}=    Get Element Attribute    ${buttonPayNow}    enabled
    
    # 3. Logika: Jika statusnya "true", maka klik
    IF    '${status}' == 'true'
        Click Element    ${buttonPayNow}
    ELSE
        Log    Tombol Pay Now dalam keadaan DISABLED (tidak bisa diklik).
    END


Validates Payment Success Page
    Wait Until Element Is Visible    ${pagePaymentSucess}

Validates Print Receipt
    Wait Until Element Is Visible    ${buttonPrintReceipt}
    Click Element    ${buttonPrintReceipt}
    Sleep    10s
    ${confirmPrint}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    ${confirmOK}    

    # Jika benar muncul (True), lakukan klik
    IF    ${confirmPrint}
        Click Element    ${confirmOK}
    ELSE
        Log    Pop-up tidak muncul, lanjut ke proses selanjutnya.
    END

Validates Close Table 
    Wait Until Element Is Visible    ${buttonCloseTable}
    Click Element    ${buttonCloseTable}



    





    


    










    
    










