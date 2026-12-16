# SoleNest — Modern Fullstack Footwear Store

SoleNest is a modern, responsive, and secure full-stack e-commerce web application for premium footwear. It features category and brand filtering, product customization, image uploading with cropping, a shopping cart, checkout, customer accounts, and a comprehensive Administrator Dashboard.

---

## 📁 Project Structure (Project Ki Files Ka Nizam)

```text
solenest/
├── public/                       # Frontend Assets (Jo user ko browser me nazar aati hain)
│   ├── index.html                # Clean HTML structure (No messy inline scripts/styles)
│   ├── css/
│   │   └── style.css             # SoleNest modern design, animations & dark/light theme
│   └── js/
│       ├── api.js                # Frontend API client (JWT tokens, fetch requests)
│       └── app.js                # Interactive UI, cart, search, modals & admin panel
│
├── routes/                       # Backend API Routes (Server ke endpoints)
│   ├── auth.js                   # Customer Signup, Login, Admin Login & JWT issuance
│   ├── products.js               # Products API (Get, Add, Update, Delete)
│   ├── orders.js                 # Orders API (Place order, Order status updates)
│   ├── users.js                  # User accounts management (Admin only)
│   ├── messages.js               # Contact Us inquiries & notification system
│   └── settings.js               # Hero shoe customizer & contact details
│
├── middleware/                   # Security Middlewares
│   └── auth.js                   # JWT Token Verification & Admin Role authorization
│
├── db/                           # Database Layer (Persistent Storage)
│   ├── database.js               # Database engine with atomic writes & CRUD helpers
│   ├── initial_data.json         # Seed products (with photos), users, orders & settings
│   └── data.json                 # Active database file (auto-generated on server start)
│
├── server.js                     # Main Express server entry point
├── package.json                  # Node.js project dependencies & start scripts
├── start.bat                     # Windows one-click server launcher
├── .env                          # Secret environment variables (PORT, Admin Password, JWT)
├── .env.example                  # Safe template for GitHub (without secrets)
├── .gitignore                    # Excludes .env, node_modules & database from GitHub
└── README.md                     # Documentation & GitHub deployment guide
```

---

## 🔒 Security Enhancements (Pehle Aur Ab Mein Faraq)

1. **No Hardcoded Passwords in Frontend:**
   - Pehle Admin password (`ADMIN_PASS = 'solenest123'`) JavaScript file me open nazar aata tha, jisse koi bhi Inspect Element karke dekh sakta tha.
   - Ab Admin password server ki `.env` file me mehfooz hai. Login karte waqt backend verify karta hai aur secure JWT token issue karta hai.
2. **Customer Passwords Hashing:**
   - Har customer ka password `bcryptjs` se cryptographic hash me convert hoke database me save hota hai.
3. **Secret Protection with `.gitignore`:**
   - `.env` file ko `.gitignore` me shamil kar diya gaya hai, taake GitHub par upload karte waqt aapke secrets leak na hon.

---

## 🚀 How to Run Locally (Apne Computer Par Kaise Chalayein)

### Step 1: Install Node.js
Agar aapke computer me Node.js install nahi hai:
- [https://nodejs.org/](https://nodejs.org/) par ja kar **LTS version** download aur install karein.

### Step 2: Install Dependencies
Terminal ya Command Prompt me `solenest` folder kholiye aur yeh command run karein:
```bash
npm install
```

### Step 3: Start the Server
```bash
npm start
```
Ya phir seedha **`start.bat`** file par double click kar dein.
Browser me website open ho jayegi:
👉 **`http://localhost:5000`**

---

## 🔑 Default Credentials (Login Information)

- **Admin Login:**
  - Password: `solenest123` *(Isko aap `.env` file me ja kar tabdeel kar sakte hain)*
- **Demo Customer Login:**
  - Email: `ayesha@mail.com`
  - Password: `solenest123`
  - *(Ya Sign up par click karke naya account create kar sakte hain)*

---

## 🐙 How to Push to GitHub (GitHub Par Kaise Upload Karein)

Jab aap apni pasandida customizations complete kar lein, to is project ko GitHub par push karne ke liye yeh steps follow karein:

### 1. Git Repository Initialize Karein:
```bash
git init
```

### 2. Files Stage Karein:
```bash
git add .
```
*(Notice: `.gitignore` ki wajah se `.env` aur `node_modules` automatically skip ho jayenge)*

### 3. Commit Karein:
```bash
git commit -m "Initial commit: SoleNest modular fullstack store"
```

### 4. GitHub Par Naya Repository Banayein:
1. [github.com](https://github.com) par login karein.
2. **New Repository** par click karein.
3. Name rakhein (e.g. `solenest`).
4. **Public** ya **Private** select karein (bina README create kiye).
5. Repository create karne ke baad GitHub aapko URL dega (e.g. `https://github.com/your-username/solenest.git`).

### 5. Remote Add Karke Push Karein:
```bash
git branch -M main
git remote add origin https://github.com/your-username/solenest.git
git push -u origin main
```

---

## 🔄 Online Changes & Synchronization (Jo Aapne Poocha Tha)

Aapne poocha:
> *"jab github per ise post kru ga to fir post kerne ke bad isme jo bhi changes kerunga wo waha online save hone chiye"*

Iske liye do baatein samajhna zaroori hain:

### 1. Code Changes (HTML/CSS/JS/Design):
Jab aap apne computer par code ya design me koi tabdeeli karein ge, to bas yeh 3 commands run karni hongi:
```bash
git add .
git commit -m "Update design and features"
git push origin main
```
Aapka online GitHub repository foran update ho jayega.

### 2. Live Website & Database Changes (Products, Orders, Admin Settings):
Website ko 24/7 online chalane ke liye jahan products aur orders database me permanently save hote rahein:
- Aap free platforms jaise **[Render.com](https://render.com)** ya **[Railway.app](https://railway.app)** use kar sakte hain.
- Yeh platforms directly aapke **GitHub** repository se connect ho jate hain.
- Jaise hi aap GitHub par koi `git push` karein ge, **Render** automatically nayi changes ko detect karke website ko online live update kar dega!
- Jo bhi product ya order live website par add hoga, wo online database me hamesha ke liye save rahega.
