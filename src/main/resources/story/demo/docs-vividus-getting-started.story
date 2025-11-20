Narrative:
In order to prove VIVIDUS runs
As a demo user
I want to open the VIVIDUS docs, navigate, and verify content

Scenario: Open VIVIDUS docs and verify Getting Started section
Given I am on main application page
When I wait until element located by `linkUrlPart(getting-started)` appears
When I click on element located by `linkUrlPart(getting-started)`
Then text `Visual Studio Code` exists
