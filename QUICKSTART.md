# Quick Start Guide

## Start the API

```bash
cd /Users/mac/BloggingPlatformAPI
ASPNETCORE_ENVIRONMENT=Development dotnet run
```

## Access Points

- **API Base URL:** http://localhost:5050
- **Swagger UI:** http://localhost:5050/swagger
- **Database:** bloggingplatform.db (SQLite)

## Quick Test Commands

### 1. Create a Blog Post
```bash
curl -X POST http://localhost:5050/posts \
  -H "Content-Type: application/json" \
  -d '{
    "title": "My First Blog Post",
    "content": "This is the content of my first blog post.",
    "category": "Technology",
    "tags": ["Tech", "Programming"]
  }'
```

### 2. Get All Posts
```bash
curl http://localhost:5050/posts
```

### 3. Get Single Post
```bash
curl http://localhost:5050/posts/1
```

### 4. Search Posts
```bash
curl http://localhost:5050/posts?term=tech
```

### 5. Update a Post
```bash
curl -X PUT http://localhost:5050/posts/1 \
  -H "Content-Type: application/json" \
  -d '{
    "title": "My Updated Blog Post",
    "content": "This is the updated content.",
    "category": "Technology",
    "tags": ["Tech", "Programming", "Updated"]
  }'
```

### 6. Delete a Post
```bash
curl -X DELETE http://localhost:5050/posts/1
```

## Run All Tests

```bash
./test-api.sh
```

## Stop the API

Press `Ctrl+C` in the terminal running the API, or:

```bash
pkill -f "dotnet run"
```

## View Logs

```bash
tail -f app.log
```

## Key Features

✅ Full CRUD operations
✅ Search functionality with wildcards
✅ Input validation
✅ Proper HTTP status codes (200, 201, 204, 400, 404)
✅ Automatic timestamps
✅ SQLite persistence
✅ Swagger documentation

## Common Issues

### Port Already in Use
If you get "address already in use" error:
```bash
pkill -f "dotnet run"
# Wait 2 seconds, then restart
```

### Can't Access Swagger
Make sure you're running in Development mode:
```bash
ASPNETCORE_ENVIRONMENT=Development dotnet run
```

### Database Issues
Delete and recreate the database:
```bash
rm bloggingplatform.db
dotnet run  # Database will be recreated automatically
```
