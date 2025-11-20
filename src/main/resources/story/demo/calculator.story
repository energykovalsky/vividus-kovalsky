Narrative:
As a tester
I want to perform division in the calculator
So that I can verify form handling, dropdowns, and result validation

Scenario: Divide numbers and clear fields
Given I am on page with URL `https://svyatoslav.biz/testlab/calc/`
When I enter `777` in field located by `name(a)`
When I enter `7` in field located by `name(b)`
When I enter `0` in field located by `name(f)`
When I click on element located by `cssSelector(input[type='radio'][value='/'])`
When I select `Clear` in dropdown located by `name(next)`
When I click on element located by `cssSelector(input[type='submit'])`
Then text `Result: 777 / 7 = 111 (with 0 fraction digits)` exists
