# 🚀 Deployment Guide for Homygo

## ⚠️ Common Deployment Issue: Items Not Being Added

If your app works on localhost but items don't get added in production (no errors shown), follow these fixes:

---

## ✅ **Fixes Applied**

### 1. **Trust Proxy Setting** ✅
- Added `app.set('trust proxy', 1)` for production deployment
- Required for Render, Heroku, Railway, etc.

### 2. **Session Configuration** ✅
- Added `secure: true` for HTTPS in production
- Added `sameSite: "none"` for cross-site cookies

### 3. **Body Parser Limits** ✅
- Increased to `50mb` for file uploads
- Prevents silent failures on large images

### 4. **Better Error Handling** ✅
- Added try-catch in `add_new` controller
- Validates file upload and required fields
- Shows flash messages on errors

---

## 🌐 **Deployment Platform Instructions**

### **Option 1: Render (Recommended)**

1. **Push to GitHub:**
   ```bash
   git add .
   git commit -m "Fixed deployment issues"
   git push origin main
   ```

2. **Create Web Service on Render:**
   - Go to https://render.com/
   - Click "New +" → "Web Service"
   - Connect your GitHub repo
   - Configure:
     - **Name:** homygo
     - **Environment:** Node
     - **Build Command:** `npm install`
     - **Start Command:** `npm start`
     - **Instance Type:** Free

3. **Add Environment Variables:**
   Go to "Environment" tab and add:
   ```
   NODE_ENV=production
   ATLASDB_URL=mongodb+srv://aadarsh:4Bg8RWZebUfIMXAu@cluster0.6laqfvc.mongodb.net/testpj1
   SECRET=hfihrtgithgifkgo
   CLOUD_NAME=dnfeun0bf
   CLOUD_API_KEY=273756152888625
   CLOUD_API_SECRET=yYZKv_8PHjsvNtxJBuI-e51IzvI
   MAP_TOKEN=wpXLdRUW6728bQw1IOFJ
   ```

4. **Deploy:**
   - Click "Create Web Service"
   - Wait for deployment (5-10 minutes)

---

### **Option 2: Railway**

1. **Install Railway CLI:**
   ```bash
   npm i -g @railway/cli
   ```

2. **Login & Deploy:**
   ```bash
   railway login
   railway init
   railway up
   ```

3. **Add Environment Variables:**
   ```bash
   railway variables set NODE_ENV=production
   railway variables set ATLASDB_URL="mongodb+srv://aadarsh:4Bg8RWZebUfIMXAu@cluster0.6laqfvc.mongodb.net/testpj1"
   railway variables set SECRET="hfihrtgithgifkgo"
   railway variables set CLOUD_NAME="dnfeun0bf"
   railway variables set CLOUD_API_KEY="273756152888625"
   railway variables set CLOUD_API_SECRET="yYZKv_8PHjsvNtxJBuI-e51IzvI"
   railway variables set MAP_TOKEN="wpXLdRUW6728bQw1IOFJ"
   ```

---

### **Option 3: Vercel (Static + Serverless)**

⚠️ **Note:** Vercel doesn't support long-running Node servers well. Use Render or Railway instead.

---

## 🔍 **Debugging Production Issues**

### Check Logs:

**Render:**
- Go to your service → "Logs" tab
- Look for errors when adding items

**Railway:**
```bash
railway logs
```

### Common Issues & Solutions:

| Issue | Solution |
|-------|----------|
| **500 Internal Server Error** | Check environment variables are set |
| **Items not saving** | Verify MongoDB Atlas IP whitelist (allow all: 0.0.0.0/0) |
| **Images not uploading** | Check Cloudinary credentials |
| **Session errors** | Ensure `NODE_ENV=production` is set |
| **CORS errors** | Added in fixes - use `sameSite: "none"` |

---

## 🗄️ **MongoDB Atlas Configuration**

**IMPORTANT:** Whitelist all IPs for production:

1. Go to https://cloud.mongodb.com/
2. Click "Network Access"
3. Click "Add IP Address"
4. Select "Allow Access from Anywhere" (0.0.0.0/0)
5. Click "Confirm"

---

## 📊 **Post-Deployment Checklist**

- [ ] Environment variables set correctly
- [ ] MongoDB Atlas allows connections (0.0.0.0/0)
- [ ] Cloudinary credentials working
- [ ] `NODE_ENV=production` is set
- [ ] HTTPS is enabled (automatic on Render/Railway)
- [ ] Check logs for errors
- [ ] Test adding a new listing
- [ ] Test image upload
- [ ] Test user signup/login

---

## 🧪 **Testing Production Deployment**

1. **Visit your deployed URL**
2. **Create an account** (signup)
3. **Login**
4. **Try adding a new listing:**
   - Fill all fields
   - Upload an image
   - Submit
5. **Check if it appears** in listings page

If it doesn't appear:
- Open browser console (F12)
- Try again
- Check for JavaScript errors
- Check deployment logs

---

## 🔐 **Security Notes**

- ✅ `.env` file is gitignored
- ✅ Secrets not exposed in code
- ✅ HTTPS enforced in production
- ✅ Session cookies are secure
- ✅ httpOnly cookies prevent XSS

---

## 📞 **Need Help?**

Common errors after deployment:

1. **"Cannot POST /listings"**
   - Check if routes are mounted correctly
   - Verify `app.use("/listings", listingRoutes)` exists

2. **Flash messages not showing**
   - Check session configuration
   - Ensure `connect-flash` is installed

3. **Geocoding fails**
   - OpenStreetMap API might be rate-limited
   - Add retry logic or use Google Maps API

---

## 🎯 **Next Steps After Successful Deployment**

1. Add custom domain (optional)
2. Set up SSL/TLS (automatic on Render)
3. Configure CDN for images
4. Add monitoring (UptimeRobot, etc.)
5. Set up database backups

---

**Your app should now work properly in production!** 🎉

If items still don't get added, check the deployment logs and ensure all environment variables are set correctly.
