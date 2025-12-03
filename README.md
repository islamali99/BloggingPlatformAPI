# Blogging Platform API

A RESTful API for a personal blogging platform built with .NET 9 and Entity Framework Core.

## Features

- ✅ Create, Read, Update, and Delete blog posts
- ✅ Search/filter posts by term (searches in title, content, and category)
- ✅ Validation with proper error messages
- ✅ SQLite database for data persistence
- ✅ RESTful design with proper HTTP status codes
- ✅ Swagger/OpenAPI documentation

## Prerequisites

- .NET 9 SDK
- Visual Studio Code or any C# compatible IDE

## Getting Started

### 1. Restore Dependencies

```bash
dotnet restore
```

### 2. Run the Application

```bash
dotnet run
```

The API will start at:
- HTTP: `http://localhost:5050`
- HTTPS: `https://localhost:5051`
- Swagger UI: `http://localhost:5050/swagger` (in Development mode)

**Note:** To enable Swagger UI, run with Development environment:
```bash
ASPNETCORE_ENVIRONMENT=Development dotnet run
```

## API Endpoints

### Get All Posts
```http
GET /posts
```

#### Filter by search term:
```http
GET /posts?term=tech
```
Searches for the term in title, content, and category fields.

**Response:** `200 OK`
```json
[
  {
    "id": 1,
    "title": "My First Blog Post",
    "content": "This is the content of my first blog post.",
    "category": "Technology",
    "tags": ["Tech", "Programming"],
    "createdAt": "2021-09-01T12:00:00Z",
    "updatedAt": "2021-09-01T12:00:00Z"
  }
]
```

### Get Single Post
```http
GET /posts/{id}
```

**Response:** `200 OK` or `404 Not Found`

### Create Post
```http
POST /posts
Content-Type: application/json

{
  "title": "My First Blog Post",
  "content": "This is the content of my first blog post.",
  "category": "Technology",
  "tags": ["Tech", "Programming"]
}
```

**Response:** `201 Created`
```json
{
  "id": 1,
  "title": "My First Blog Post",
  "content": "This is the content of my first blog post.",
  "category": "Technology",
  "tags": ["Tech", "Programming"],
  "createdAt": "2021-09-01T12:00:00Z",
  "updatedAt": "2021-09-01T12:00:00Z"
}
```

**Validation Errors:** `400 Bad Request`

### Update Post
```http
PUT /posts/{id}
Content-Type: application/json

{
  "title": "My Updated Blog Post",
  "content": "This is the updated content of my first blog post.",
  "category": "Technology",
  "tags": ["Tech", "Programming"]
}
```

**Response:** `200 OK`, `400 Bad Request`, or `404 Not Found`

### Delete Post
```http
DELETE /posts/{id}
```

**Response:** `204 No Content` or `404 Not Found`

## Project Structure

```
BloggingPlatformAPI/
├── Controllers/
│   └── PostsController.cs       # API endpoints
├── Data/
│   └── ApplicationDbContext.cs  # Database context
├── DTOs/
│   ├── BlogPostResponseDto.cs   # Response DTO
│   ├── CreateBlogPostDto.cs     # Create request DTO
│   └── UpdateBlogPostDto.cs     # Update request DTO
├── Models/
│   └── BlogPost.cs              # Blog post entity
├── Program.cs                    # Application entry point
└── BloggingPlatformAPI.csproj   # Project configuration
```

## Technology Stack

- **Framework:** .NET 9
- **Database:** SQLite with Entity Framework Core
- **API Documentation:** Swagger/OpenAPI

## Testing the API

You can test the API using:
1. **Swagger UI** - Navigate to `http://localhost:5050/swagger` when the app is running (Development mode)
2. **Test Script** - Run `./test-api.sh` for comprehensive automated tests
3. **cURL** - Command line tool
4. **Postman** - API testing platform
5. **VS Code REST Client** - Extension for VS Code with `api-tests.http` file

### Example cURL Commands

Create a post:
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

Get all posts:
```bash
curl http://localhost:5050/posts
```

Search posts:
```bash
curl http://localhost:5050/posts?term=tech
```

## Database

The application uses SQLite with a database file named `bloggingplatform.db` created in the project root. The database is automatically created when the application starts for the first time.

## Status Codes

- `200 OK` - Successful GET/PUT request
- `201 Created` - Successful POST request
- `204 No Content` - Successful DELETE request
- `400 Bad Request` - Validation errors
- `404 Not Found` - Resource not found

https://roadmap.sh/projects/blogging-platform-api