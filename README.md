# Homygo - Property Listing Platform

A full-stack web application for listing and managing properties with user authentication, reviews, and cloud storage.

## 🚀 Quick Start

### Prerequisites
- Node.js v22.14.0 (as specified in package.json)
- MongoDB Atlas account
- Cloudinary account (for image uploads)

### Installation

1. **Install dependencies:**
   ```bash
   npm install
   ```

2. **Configure environment variables:**
   
   The `.env` file is already configured. Verify these settings:
   - `ATLASDB_URL` - MongoDB Atlas connection string
   - `CLOUD_NAME`, `CLOUD_API_KEY`, `CLOUD_API_SECRET` - Cloudinary credentials
   - `MAP_TOKEN` - Mapbox/Map service token
   - `SECRET` - Session secret key

3. **Fix MongoDB Atlas Connection:**
   
   If you're getting connection errors, you need to:
   
   **a) Whitelist your IP address:**
   - Go to [MongoDB Atlas](https://cloud.mongodb.com/)
   - Select your cluster
   - Click "Network Access" in the left sidebar
   - Click "Add IP Address"
   - Either add your current IP or click "Allow Access from Anywhere" (0.0.0.0/0)
   
   **b) Verify cluster is active:**
   - Make sure your Atlas cluster is not paused
   - Free tier clusters auto-pause after inactivity
   
   **c) Check credentials:**
   - Verify username: `shamaprv80_db_user`
   - Verify password: `dr37HJT5HmrN27ki`
   - Update `.env` if credentials changed

4. **Start the server:**
   ```bash
   npm start
   ```
   
   Or for development with auto-reload:
   ```bash
   npm run dev
   ```

5. **Access the application:**
   ```
   http://localhost:8080
   ```

## 📁 Project Structure

```
├── app.js                 # Main application file
├── models/               # Mongoose models
│   ├── listing.js
│   ├── review.js
│   └── user.js
├── routes/               # Express routes
│   ├── listing.js
│   ├── review.js
│   └── user.js
├── controllers/          # Route controllers
├── views/                # EJS templates
├── public/               # Static files (CSS, JS)
├── middleware.js         # Custom middleware
├── schema.js            # Joi validation schemas
└── cloudConfig.js       # Cloudinary configuration
```

## 🔧 Available Scripts

- `npm start` - Start production server
- `npm run dev` - Start development server with nodemon
- `npm test` - Run tests (not configured yet)

## 🛠️ Technologies Used

- **Backend:** Node.js, Express.js
- **Database:** MongoDB Atlas (Mongoose ODM)
- **Authentication:** Passport.js (Local Strategy)
- **File Upload:** Multer + Cloudinary
- **Template Engine:** EJS
- **Validation:** Joi
- **Session Management:** Express-session with MongoDB store

## 🔐 Security Features

- Password hashing with bcrypt (via passport-local-mongoose)
- HTTP-only cookies
- Session management with MongoDB store
- CSRF protection ready
- Environment variable configuration

## 📝 Current Issues & Solutions

### Issue: MongoDB Connection Error
**Error Message:** "Could not connect to any servers in your MongoDB Atlas cluster"

**Solutions:**
1. Whitelist your IP in MongoDB Atlas Network Access
2. Check if cluster is active (not paused)
3. Verify credentials in `.env` file
4. Ensure you have internet connectivity

### Issue: TLS/SSL Error (Fixed)
The project now runs with `NODE_OPTIONS='--tls-min-v1.2'` to ensure compatibility with MongoDB Atlas.

## 🌐 Routes

- `/` - Login page
- `/signup` - User registration
- `/listings` - All property listings
- `/listings/new` - Create new listing
- `/listings/:id` - View listing details
- `/about` - About page
- `/contacts` - Contact page

## 👤 Default User Setup

To create your first user, visit `/signup` after starting the server.

## 📸 Image Upload

Images are stored on Cloudinary in the `homygo_Dev` folder. Supported formats: PNG, JPG, JPEG.

## 🤝 Contributing

Feel free to fork and submit pull requests!

## 📄 License

ISC License
# homygo-master
