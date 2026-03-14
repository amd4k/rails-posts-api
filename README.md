# Rails Posts API

A simple Ruby on Rails API application that demonstrates basic REST endpoints with associations.

The application has two models:

* **User**
* **Post**

Relationship:

* A **User has many Posts**
* A **Post belongs to a User**

The API allows:

* Creating a user with posts
* Listing posts with user details
* Updating a post

---

# Requirements

* Ruby
* Rails
* SQLite (default Rails DB)
* Postman (for testing API)

---

# Setup Instructions

1. Clone the repository

```
git clone <your-repository-url>
cd <project-folder>
```

2. Install dependencies

```
bundle install
```

3. Setup the database

```
rails db:create
rails db:migrate
```

4. Start the Rails server

```
rails s
```

The server will start at:

```
http://localhost:3000
```

---

# API Endpoints

## 1. Create User with Posts

**Endpoint**

```
POST /users
```

**Postman Setup**

Method: `POST`
URL:

```
http://localhost:3000/users
```

Headers:

```
Content-Type: application/json
```

Body → `raw` → `JSON`

```
{
  "user": {
    "email": "test@mail.com",
    "full_name": "John Doe"
  },
  "posts": [
    {
      "title": "First Post",
      "status": "draft"
    },
    {
      "title": "Second Post",
      "status": "published"
    }
  ]
}
```

Click **Send**.

This will create a user and associated posts.

---

## 2. List Posts with User Details

**Endpoint**

```
GET /posts
```

Postman Setup:

Method: `GET`

URL:

```
http://localhost:3000/posts
```

Click **Send**.

Example response:

```
[
  {
    "id": 1,
    "title": "First Post",
    "status": "draft",
    "user": {
      "id": 1,
      "email": "test@mail.com",
      "full_name": "John Doe"
    }
  }
]
```

---

## 3. Update a Post

**Endpoint**

```
PATCH /posts/:id
```

Example:

```
PATCH /posts/1
```

Postman Setup:

Method: `PATCH`

URL:

```
http://localhost:3000/posts/1
```

Headers:

```
Content-Type: application/json
```

Body → `raw` → `JSON`

```
{
  "title": "Updated Post Title",
  "status": "published"
}
```

Click **Send** to update the post.

---

# Verify Routes

You can check available routes with:

```
rails routes
```

Expected routes include:

```
POST   /users
GET    /posts
PATCH  /posts/:id
```

---

# Technologies Used

* Ruby on Rails (API mode)
* SQLite
* Postman for API testing
