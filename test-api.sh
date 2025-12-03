#!/bin/bash

echo "=========================================="
echo "Testing Blogging Platform API"
echo "=========================================="
echo ""

BASE_URL="http://localhost:5050"

echo "1. Testing GET /posts (should return empty array initially)"
echo "---"
curl -s -X GET "$BASE_URL/posts" | python3 -m json.tool
echo ""
echo ""

echo "2. Creating first blog post"
echo "---"
POST1=$(curl -s -X POST "$BASE_URL/posts" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "My First Blog Post",
    "content": "This is the content of my first blog post.",
    "category": "Technology",
    "tags": ["Tech", "Programming"]
  }')
echo "$POST1" | python3 -m json.tool
POST1_ID=$(echo "$POST1" | python3 -c "import sys, json; print(json.load(sys.stdin)['id'])")
echo ""
echo ""

echo "3. Creating second blog post"
echo "---"
POST2=$(curl -s -X POST "$BASE_URL/posts" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Learning C# and .NET",
    "content": "Today I learned about building RESTful APIs with .NET. It is amazing!",
    "category": "Technology",
    "tags": ["CSharp", "DotNet", "Learning"]
  }')
echo "$POST2" | python3 -m json.tool
POST2_ID=$(echo "$POST2" | python3 -c "import sys, json; print(json.load(sys.stdin)['id'])")
echo ""
echo ""

echo "4. Creating third blog post"
echo "---"
POST3=$(curl -s -X POST "$BASE_URL/posts" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "My Cooking Adventure",
    "content": "Today I cooked a delicious pasta dish. Here is the recipe...",
    "category": "Food",
    "tags": ["Cooking", "Recipe"]
  }')
echo "$POST3" | python3 -m json.tool
POST3_ID=$(echo "$POST3" | python3 -c "import sys, json; print(json.load(sys.stdin)['id'])")
echo ""
echo ""

echo "5. Getting all posts"
echo "---"
curl -s -X GET "$BASE_URL/posts" | python3 -m json.tool
echo ""
echo ""

echo "6. Getting single post (ID: $POST1_ID)"
echo "---"
curl -s -X GET "$BASE_URL/posts/$POST1_ID" | python3 -m json.tool
echo ""
echo ""

echo "7. Searching posts with term 'tech'"
echo "---"
curl -s -X GET "$BASE_URL/posts?term=tech" | python3 -m json.tool
echo ""
echo ""

echo "8. Searching posts with term 'cooking'"
echo "---"
curl -s -X GET "$BASE_URL/posts?term=cooking" | python3 -m json.tool
echo ""
echo ""

echo "9. Updating post (ID: $POST1_ID)"
echo "---"
curl -s -X PUT "$BASE_URL/posts/$POST1_ID" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "My Updated First Blog Post",
    "content": "This is the UPDATED content of my first blog post with more details!",
    "category": "Technology",
    "tags": ["Tech", "Programming", "Updated"]
  }' | python3 -m json.tool
echo ""
echo ""

echo "10. Getting updated post (ID: $POST1_ID)"
echo "---"
curl -s -X GET "$BASE_URL/posts/$POST1_ID" | python3 -m json.tool
echo ""
echo ""

echo "11. Testing validation - missing title (should return 400)"
echo "---"
curl -s -X POST "$BASE_URL/posts" \
  -H "Content-Type: application/json" \
  -d '{
    "content": "Content without title",
    "category": "Test",
    "tags": []
  }' | python3 -m json.tool
echo ""
echo ""

echo "12. Testing validation - empty content (should return 400)"
echo "---"
curl -s -X POST "$BASE_URL/posts" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Title without content",
    "content": "",
    "category": "Test",
    "tags": []
  }' | python3 -m json.tool
echo ""
echo ""

echo "13. Testing 404 - getting non-existent post"
echo "---"
curl -s -X GET "$BASE_URL/posts/9999" | python3 -m json.tool
echo ""
echo ""

echo "14. Testing 404 - updating non-existent post"
echo "---"
curl -s -X PUT "$BASE_URL/posts/9999" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Test",
    "content": "Test",
    "category": "Test",
    "tags": []
  }' | python3 -m json.tool
echo ""
echo ""

echo "15. Deleting post (ID: $POST3_ID)"
echo "---"
curl -s -X DELETE "$BASE_URL/posts/$POST3_ID" -w "HTTP Status: %{http_code}\n"
echo ""
echo ""

echo "16. Verifying post was deleted (should return 404)"
echo "---"
curl -s -X GET "$BASE_URL/posts/$POST3_ID" | python3 -m json.tool
echo ""
echo ""

echo "17. Getting all remaining posts"
echo "---"
curl -s -X GET "$BASE_URL/posts" | python3 -m json.tool
echo ""
echo ""

echo "=========================================="
echo "All tests completed!"
echo "=========================================="
