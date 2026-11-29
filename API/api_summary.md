
# API Interaction Summary

## 1. What is a REST API?

A REST API allows two applications to communicate with each other over the internet using HTTP requests. It helps applications exchange data in formats such as JSON. We can use methods like GET to request information from a server.

## 2. HTTP Status Codes

- **200 OK:** The request was successful and the server returned the requested data.
- **404 Not Found:** The requested resource or URL could not be found on the server.

## 3. jq Filter Used

Command:

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

Explanation:

- `cat API/github_profile.json` reads the saved GitHub profile response.
- `jq` processes and extracts information from JSON data.
- `.name` extracts the GitHub profile name.
- `.public_repos` extracts the number of public repositories.
- `.followers` extracts the follower count.
- `.created_at` extracts the account creation date.
- `{}` creates a new JSON object containing these selected fields.

## 4. API Sources

- GitHub Users API: https://api.github.com/users/yashurao4550
- JSONPlaceholder Posts API: https://jsonplaceholder.typicode.com/posts

The GitHub API returned my profile information, while JSONPlaceholder returned 100 sample posts.

