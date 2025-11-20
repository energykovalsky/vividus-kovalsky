Narrative:
As a tester
I want to verify the Export Simulator web app
So that I can confirm that key functional behaviors match acceptance criteria

Scenario: Verify Export Simulator behaviors

Given I am on page with URL `https://my-scheduled-reports-simulator.netlify.app/`

When I UNCHECK checkbox located by `id(access-toggle)`
Then text `You do not have access to the export report. Please contact your system administrator.` exists



Scenario: Verify Export Simulator export format availability based on report size 100000 rows (Generic report)

When I CHECK checkbox located by `id(access-toggle)`
When I select `100,000 rows (very large)` in dropdown located by `id(rows-select)`
When I wait until element located by `xpath(//*[@id="reports-body"]/tr[1]/td[4])` contains text `100,000`

When I click on element located by `xpath(//*[@id="reports-body"]/tr[1]/td[5]/button)`
When I wait until element located by `xpath(//*[@id="do-export"])` appears
Then dropdown located by `xpath(//*[@id="format-select"])` contains options:
| state | item |
| true  | CSV  |
| false | XML  |
| false | txt  |

When I wait until element located by `xpath(//*[@id='format-list']/div[1]/div[2])` contains text `available`
When I wait until element located by `xpath(//*[@id="format-list"]/div[2]/div[2])` contains text `not available`
When I wait until element located by `xpath(//*[@id="format-list"]/div[3]/div[2])` contains text `not available`
When I wait until element located by `xpath(//*[@id="format-list"]/div[4]/div[2])` contains text `available`
When I wait until element located by `xpath(//*[@id="format-list"]/div[5]/div[2])` contains text `available`
When I wait until element located by `xpath(//*[@id="format-list"]/div[6]/div[2])` contains text `not available`
When I wait until element located by `xpath(//*[@id="format-list"]/div[7]/div[2])` contains text `not available`
When I click on element located by `xpath(//*[@id="format-list"]/div[7]/div[2]/span[2]/button)`
Then text `pdf increased is not available for this report type.` exists

When I click on element located by `xpath(//*[@id="format-list"]/div[7]/div[2]/span[2]/button)`
When I click on element located by `xpath(//*[@id="format-list"]/div[6]/div[2]/span[2]/button)`
Then text `PDF format is not available due to report size.` exists
When I click on element located by `xpath(//*[@id="format-list"]/div[6]/div[2]/span[2]/button)`
When I click on element located by `id(close-popup)`




Scenario: Verify Export Simulator export format availability based on report size 20000 rows (Payroll report)

When I select `20,000 rows (Excel limit)` in dropdown located by `id(rows-select)`
When I wait until element located by `xpath(//*[@id="reports-body"]/tr[1]/td[4])` contains text `20,000`

When I click on element located by `xpath(//*[@id="reports-body"]/tr[2]/td[5]/button)`
When I wait until element located by `xpath(//*[@id="do-export"])` appears
Then dropdown located by `xpath(//*[@id="format-select"])` contains options:
| state | item          |
| true  | CSV           |
| false | Excel         |
| false | XML           |
| false | txt           |
| false | pdf increased |

When I wait until element located by `xpath(//*[@id='format-list']/div[1]/div[2])` contains text `available`
When I wait until element located by `xpath(//*[@id="format-list"]/div[2]/div[2])` contains text `available`
When I wait until element located by `xpath(//*[@id="format-list"]/div[3]/div[2])` contains text `not available`
When I wait until element located by `xpath(//*[@id="format-list"]/div[4]/div[2])` contains text `available`
When I wait until element located by `xpath(//*[@id="format-list"]/div[5]/div[2])` contains text `available`
When I wait until element located by `xpath(//*[@id="format-list"]/div[6]/div[2])` contains text `not available`
When I wait until element located by `xpath(//*[@id="format-list"]/div[7]/div[2])` contains text `available`
When I click on element located by `xpath(//*[@id="format-list"]/div[6]/div[2]/span[2]/button)`
Then text `PDF format is not available due to report size.` exists
When I click on element located by `id(close-popup)`




Scenario: Verify Export Simulator export format availability based on report size 10000 rows (Generic report)

When I select `10,000 rows (HTML/PDF limit)` in dropdown located by `id(rows-select)`
When I wait until element located by `xpath(//*[@id="reports-body"]/tr[1]/td[4])` contains text `10,000`

When I click on element located by `xpath(//*[@id="reports-body"]/tr[1]/td[5]/button)`
When I wait until element located by `xpath(//*[@id="do-export"])` appears
Then dropdown located by `xpath(//*[@id="format-select"])` contains options:
| state | item  |
| true  | CSV   |
| false | Excel |
| false | HTML  |
| false | XML   |
| false | txt   |
| false | PDF   |

When I wait until element located by `xpath(//*[@id='format-list']/div[1]/div[2])` contains text `available`
When I wait until element located by `xpath(//*[@id="format-list"]/div[2]/div[2])` contains text `available`
When I wait until element located by `xpath(//*[@id="format-list"]/div[3]/div[2])` contains text `available`
When I wait until element located by `xpath(//*[@id="format-list"]/div[4]/div[2])` contains text `available`
When I wait until element located by `xpath(//*[@id="format-list"]/div[5]/div[2])` contains text `available`
When I wait until element located by `xpath(//*[@id="format-list"]/div[6]/div[2])` contains text `available`
When I wait until element located by `xpath(//*[@id="format-list"]/div[7]/div[2])` contains text `not available`
When I click on element located by `xpath(//*[@id="format-list"]/div[7]/div[2]/span[2]/button)`
Then text `pdf increased is not available for this report type.` exists
