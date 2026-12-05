# API Integration and JSON Data Processing

## 1. Introduction

An API (Application Programming Interface) allows two software applications to communicate and exchange data. In this project, I used public REST APIs to retrieve GitHub profile information and sample post data.

## 2. GitHub REST API

**API Endpoint:** `https://api.github.com/users/divyanshisagal561-cpu`

The GitHub REST API was used to retrieve public profile information.

### Extracted Profile Information

| Attribute | Value |
|---|---|
| Name | Divyanshi Sagal |
| Public Repositories | 30 |
| Followers | 0 |
| Account Created | 14 June 2026 |

The response was saved locally in `github_profile.json`.

## 3. JSONPlaceholder API

**API Endpoint:** `https://jsonplaceholder.typicode.com/posts`

The JSONPlaceholder API was used to retrieve sample post data.

- Total records retrieved: 100
- File name: `sample_posts.json`
- Data format: JSON

## 4. HTTP Status Codes

- **200 OK:** The request was successful, and the server returned the requested data.
- **404 Not Found:** The requested resource could not be found on the server.

## 5. JSON Processing Using jq

`jq` is a command-line tool used to process and extract information from JSON files.

Commands used:

```bash
jq '{name, public_repos, followers, created_at}' github_profile.json
```

This command extracts selected GitHub profile fields.

```bash
jq length sample_posts.json
```

This command counts the number of records in the sample posts file.

## 6. Conclusion

This task provided practical experience with REST APIs, HTTP requests, JSON data, and command-line processing using curl and jq. All retrieved data was stored locally in the project directory.