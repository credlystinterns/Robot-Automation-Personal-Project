*** Settings ***
Library     SeleniumLibrary



*** Variables ***
${BASE_URL}     https://www.saucedemo.com/
${USER_NAME}    standard_user
${PASSWORD}     secret_sauce
${FIRST_NAME}   Nirmalya
${LAST_NAME}    Dash
${ZIP}          999999

*** Test Cases ***
Login Successfully 
    
    Open Application
    Login To Application
    Add Products To Cart
    Complete Checkout
    Logout
    Close Browser

   

*** Keywords ***
Open Application
      Open Browser    ${BASE_URL}    chrome
      Maximize Browser Window 

login To Application
      Input Text     id=user-name     ${USER_NAME}
      Sleep    3seconds
      Input Text     id=password      ${PASSWORD}
      Sleep    3seconds
      Click Button   id=login-button
      Page Should Contain         Products
Add Products To Cart
       Wait Until Element Is Visible    css=.product_sort_container    10s
       Select From List By Label    css=.product_sort_container    Price (low to high)
       Sleep     3s     
       Click Button    id=add-to-cart-sauce-labs-backpack 

       Wait Until Element Is Visible    css=.shopping_cart_link    10s
       Click Element    css=.shopping_cart_link
       Sleep     3s 
       Wait Until Page Contains    Your Cart    10s

Complete Checkout
       Wait Until Element Is Visible    id=checkout    10s
       Scroll Element Into View         id=checkout
       Click Element                    id=checkout
       Sleep     3s

       Wait Until Element Is Visible    id=first-name       10s   
       Input Text      id=first-name    ${FIRST_NAME}
       Input Text      id=last-name     ${LAST_NAME}
       Input Text      id=postal-code   ${ZIP}
       Sleep    3seconds
    
       Click Button    id=continue
       Sleep    3s

       Wait Until Element Is Visible    id=finish    10s
       Click Button    id=finish
       Sleep    3s
       Click Button    id=back-to-products
       Sleep    3s


Logout
       Click Button   id=react-burger-menu-btn
       Sleep    3s
       Click Element  id=logout_sidebar_link
       Sleep    3s