Description: Test demoing VIVIDUS capabilities for REST API using JSONPlaceholder

Scenario: Verify user information from JSONPlaceholder
When I execute HTTP GET request for resource with URL `https://jsonplaceholder.typicode.com/users/1`
Then `${responseCode}` is equal to `200`
Then JSON element value from `${response}` by JSON path `$.username` is equal to `Bret`
Then JSON element value from `${response}` by JSON path `$.address.city` is equal to `Gwenborough`
