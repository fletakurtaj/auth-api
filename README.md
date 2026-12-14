# 🔐 Auth API — JWT Authentication Service

A clean Ruby on Rails authentication API, built for a backend engineering portfolio.
Provides secure signup, login, JWT authentication and a protected route.

---

## 🚀 Features

- ✔️ User registration (Signup)
- ✔️ Secure login using JWT
- ✔️ Protected `/me` endpoint
- ✔️ Password hashing (bcrypt)
- ✔️ Clean JSON responses
- ✔️ Lightweight Rails API-only structure
- ✔️ Ready for integration with frontend apps (React, Next.js, mobile)

---

## 🛠️ Tech Stack

- Ruby: 3.3.0
- Rails: 7.1.x
- Database: PostgreSQL
- Auth: JWT
- Password Hashing: bcrypt
- Environment: WSL2 (Ubuntu)

---

## 📌 API Endpoints

### ✅ POST /signup

Creates a new user account.

**Request**

```json
{
  "user": {
    "email": "test@example.com",
    "password": "password123",
    "password_confirmation": "password123"
  }
}
```

**Response** `201 Created`

```json
{
  "message": "Account created successfully",
  "user": {
    "id": 1,
    "email": "test@example.com"
  }
}
```

### ✅ POST /login

Authenticates the user and returns a JWT token.

**Request**

```json
{
  "email": "test@example.com",
  "password": "password123"
}
```

**Response** `200 OK`

```json
{
  "token": "jwt.token.value",
  "user": {
    "id": 1,
    "email": "test@example.com"
  }
}
```

### ⭐ GET /me (Protected)

Returns the logged-in user.

**Required header**

```
Authorization: Bearer <token>
```

**Response** `200 OK`

```json
{
  "user": {
    "id": 1,
    "email": "test@example.com"
  }
}
```

---

## 🔐 How Authentication Works

**1️⃣ Signup**

- Validates the email format
- Checks that the email is unique
- Hashes the password with bcrypt
- Saves the user to the database

**2️⃣ Login**

- The user sends email + password
- The server verifies them
- If valid, it creates a JWT token containing the `user_id`
- The client stores this token (frontend, mobile app, etc.)

**3️⃣ Calling protected routes**

The client sends:

```
Authorization: Bearer <jwt_token>
```

The server then:

1. Extracts the token
2. Decodes it with the `SECRET_KEY_BASE` secret
3. Reads the `user_id`
4. Loads the user and returns it

| Case | Result |
|------|--------|
| Header missing | `401 Unauthorized` |
| Token invalid | `401 Unauthorized` |
| User no longer exists | `404 Not Found` |

---

## 📁 Folder Structure (Important Files)

```
app/
  controllers/
    auth_controller.rb    # signup, login, me (token encoding and decoding)
  models/
    user.rb               # bcrypt password hashing
config/
  routes.rb               # /signup, /login, /me
db/
test/
```

---

## 🧪 Running the Project Locally

**1️⃣ Clone the repo**

```bash
git clone https://github.com/fletakurtaj/auth-api.git
cd auth-api
```

**2️⃣ Install dependencies**

```bash
bundle install
```

**3️⃣ Set the JWT secret**

Tokens are signed with the `SECRET_KEY_BASE` environment variable, so set it before starting the server:

```bash
export SECRET_KEY_BASE=$(rails secret)
```

**4️⃣ Set up the database**

```bash
rails db:create db:migrate
```

**5️⃣ Start the server**

```bash
rails server
```

The API runs at 👉 http://localhost:3000

---

## 🧩 Example Testing Commands

**Signup**

```bash
curl -X POST http://localhost:3000/signup \
  -H "Content-Type: application/json" \
  -d '{"user":{"email":"test@example.com","password":"123456","password_confirmation":"123456"}}'
```

**Login**

```bash
curl -X POST http://localhost:3000/login \
  -H "Content-Type: application/json" \
  -d '{"email":"test@example.com","password":"123456"}'
```

**Access the protected route**

```bash
curl http://localhost:3000/me \
  -H "Authorization: Bearer <your_token_here>"
```

---

## 👤 Author

**Fleta Kurtaj**
Backend Engineer — Ruby on Rails
GitHub: https://github.com/fletakurtaj
