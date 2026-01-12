# README
# LessonHub – Web Application

## Project Description
LessonHub is a web-based application developed using **Ruby on Rails**.  
The platform is designed to manage and share educational lessons, allowing users to browse free and premium content, while administrators can manage lessons through an admin panel.

The application supports authentication, role-based access, and subscription-based premium content.

---

## Technologies Used
- Ruby on Rails
- PostgreSQL
- HTML, Tailwind CSS
- JavaScript
- Devise (Authentication)
- Stripe (Payments & Subscriptions)
- Active Storage (File Uploads)

---

## User Roles
- **Guest User** – Can view free lessons
- **Registered User** – Can access free content and subscribe to premium plans
- **Admin** – Manages lessons, categories, and users through the admin panel

---

## Main Features
- User registration and authentication
- Lesson listing with search and filtering
- Free and Pro (premium) lessons
- Stripe-based subscription payments
- Admin dashboard for managing content
- Secure access control
- Responsive UI design

---

## System Architecture
The system follows a layered architecture:
- Presentation Layer (UI – Browser)
- Application Layer (Rails Controllers, Models, Views)
- Database Layer (PostgreSQL)
- External Services (Stripe, File Storage)

---

## Installation Instructions
1. Clone the project repository
2. Run `bundle install`
3. Set up the database using `rails db:create db:migrate`
4. Start the server with `rails server`
5. Open the browser at `http://localhost:3000`

---

## Author
Arjeta Ademi


