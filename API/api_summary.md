
# API Integration Summary

## 1. Introduction

This section demonstrates working with REST APIs using curl and processing JSON responses using jq.

## 2. What is a REST API?

A REST API allows different applications to communicate over the internet using HTTP requests.

Common HTTP methods include:
- GET – Retrieve information.
- POST – Create information.
- PUT – Update information.
- DELETE – Remove information.

## 3. HTTP Status Codes

| Status Code | Meaning |
|---|---|
| 200 | OK – Request successful |
| 201 | Created – Resource created |
| 400 | Bad Request |
| 401 | Unauthorized |
| 404 | Not Found |
| 500 | Internal Server Error |

## 4. GitHub API Integration

**API Endpoint:**
https://api.github.com/users/SHARudra

The GitHub API was used to retrieve public profile information.

### Retrieved Profile Information

| Field | Value |
|---|---|
| Username | ShaRudra |
| Display Name | Not set |
| Public Repositories | 1 |
| Followers | 0 |
| Account Creation Date | 2026-09-24 |

### Command Used

```bash
curl -L https://api.github.com/users/SHARudra -o API/github_profile.json
```

### JSON Extraction Using jq

```bash
cat API/github_profile.json | jq '{name, login, public_repos, followers, created_at}'
```

## 5. JSONPlaceholder API Integration

**API Endpoint:**
https://jsonplaceholder.typicode.com/posts

JSONPlaceholder was used to retrieve sample post data.

### Command Used

```bash
curl -L https://jsonplaceholder.typicode.com/posts -o API/sample_posts.json
```

### Number of Posts Retrieved

```bash
cat API/sample_posts.json | jq 'length'
```

**Result:** 100 posts retrieved successfully.

## 6. Tools Used

- curl – Fetches data from REST API endpoints.
- jq – Extracts and processes JSON data.
- Git Bash – Command-line environment.
- GitHub REST API – Retrieves public GitHub profile information.
- JSONPlaceholder – Provides sample JSON data.

## 7. Conclusion

Successfully retrieved GitHub profile information and sample posts
from JSONPlaceholder using REST API requests.

The responses were saved as JSON files and processed using jq.

