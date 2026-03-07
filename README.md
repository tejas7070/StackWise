# StackWise

StackWise is a StackOverflow-style Q&A application built with Ruby on Rails where developers can ask questions, share answers, and collaborate to solve problems.

The platform enables users to interact through answers, likes, and threaded comments while allowing question owners to highlight the most helpful solution.

---

## 🚀 Features

* User authentication using Devise
* Users can create and manage questions
* Users can submit answers to questions
* Like system for answers
* Threaded comments on answers
* Question owners can mark answers as accepted or rejected
* Accepted answers are automatically highlighted
* Clean relational database design using ActiveRecord
* PostgreSQL database integration

---

## 🏗 Tech Stack

Backend

* Ruby on Rails

Authentication

* Devise

Database

* PostgreSQL

Architecture

* MVC (Model View Controller)

ORM

* ActiveRecord

---

## 🧩 Application Architecture

The application follows Rails MVC architecture.

### Models

* User
* Question
* Answer
* Comment
* Like

### Relationships

User

* has_many questions
* has_many answers
* has_many comments
* has_many likes

Question

* belongs_to user
* has_many answers

Answer

* belongs_to user
* belongs_to question
* has_many comments
* has_many likes

Comment

* belongs_to user
* belongs_to answer

Like

* belongs_to user
* belongs_to answer

---

## 📌 Key Functionalities

### Authentication

User authentication and session management is handled using Devise.

### Questions

Authenticated users can create questions which are visible to other users.

### Answers

Users can submit answers to help solve questions.

### Likes

Users can like answers to highlight helpful solutions.

### Comments

Each answer supports threaded comments to allow discussions and clarifications.

### Accepted Answers

The question owner can mark an answer as **accepted or rejected**.
Accepted answers are highlighted and displayed at the top.

---

## 🗄 Database

The application uses PostgreSQL for persistent data storage with relational associations managed through ActiveRecord.

---

## ⚙️ Setup Instructions

Clone the repository

git clone https://github.com/yourusername/stackwise.git

Navigate to project directory

cd stackwise

Install dependencies

bundle install

Setup database

rails db:create
rails db:migrate

Run the server

rails server

Open in browser

http://localhost:3000

---

## 📈 Future Improvements

* Question tagging system
* Search functionality
* User reputation system
* Notifications
* Pagination
* REST API support

---

## 👨‍💻 Author

Tejas
Full Stack Developer
