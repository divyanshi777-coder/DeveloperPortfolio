# API Interaction Summary

## 1. What is a REST API?

A REST API allows different applications to communicate with each other over the internet using HTTP methods. It helps clients request data from servers and receive responses in a structured format such as JSON.

## 2. HTTP Status Codes

- **200 OK:** Indicates that the request was successful and the server returned the requested data.
- **404 Not Found:** Indicates that the requested resource or URL could not be found on the server.

## 3. jq Filter Used

The following jq filter was used to extract four specific fields from the GitHub profile JSON response:

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

Explanation:

- `cat`: Reads the JSON file.
- `|`: Passes the output to the next command.
- `jq`: Processes and filters JSON data.
- `name:.name`: Extracts the profile name.
- `repos:.public_repos`: Extracts the number of public repositories.
- `followers:.followers`: Extracts the follower count.
- `joined:.created_at`: Extracts the account creation date.
