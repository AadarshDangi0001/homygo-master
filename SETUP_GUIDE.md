# 🚀 Setup Guide - Fix MongoDB Connection

Your server is **running successfully** on `http://localhost:8080` ✅

However, you need to fix the **MongoDB Atlas connection** to make the database work.

## Current Status
- ✅ Server is running on port 8080
- ✅ TLS/SSL issues fixed
- ❌ MongoDB connection blocked

## 🔧 Fix MongoDB Connection (Required)

### Step 1: Check Your Current IP Address

Run this command to find your public IP:
```bash
curl ifconfig.me
```

### Step 2: Whitelist Your IP in MongoDB Atlas

1. **Go to MongoDB Atlas:**
   - Visit: https://cloud.mongodb.com/
   - Log in with your credentials

2. **Navigate to Network Access:**
   - Click on "Network Access" in the left sidebar
   - Click the "Add IP Address" button

3. **Add Your IP:**
   - **Option A (Recommended for development):**
     - Click "Allow Access from Anywhere"
     - This adds `0.0.0.0/0` (all IPs)
   
   - **Option B (More secure):**
     - Enter your specific IP address from Step 1
     - Add a description (e.g., "My Development Machine")

4. **Confirm:**
   - Click "Confirm"
   - Wait 1-2 minutes for changes to propagate

### Step 3: Verify Cluster is Active

1. In MongoDB Atlas, click on "Database" (left sidebar)
2. Check if your cluster shows as "Active"
3. If it says "Paused":
   - Click the cluster name
   - Click "Resume" button
   - Wait for it to become active

### Step 4: Restart Your Server

After whitelisting your IP:
```bash
npm start
```

You should see:
```
✅ Connected to MongoDB Database
server is listening to port:8080
```

## 🎯 Access Your Application

Once MongoDB is connected:
- **Home/Login:** http://localhost:8080
- **Signup:** http://localhost:8080/signup
- **Listings:** http://localhost:8080/listings
- **About:** http://localhost:8080/about

## 🔍 Troubleshooting

### Still getting connection errors?

**Check 1: Verify credentials**
Open `.env` file and verify:
- Username: `shamaprv80_db_user`
- Password: `dr37HJT5HmrN27ki`

**Check 2: Test connection string**
```bash
# Install MongoDB Compass or use mongosh to test connection
mongosh "mongodb+srv://shamaprv80_db_user:dr37HJT5HmrN27ki@cluster0.sxzcy8x.mongodb.net/?retryWrites=true&w=majority"
```

**Check 3: Firewall/VPN**
- Disable VPN temporarily
- Check if your network/firewall blocks MongoDB ports

**Check 4: Create new database user**
If credentials don't work:
1. Go to MongoDB Atlas → Database Access
2. Create a new user with password
3. Update `.env` with new credentials

## 📞 Need Help?

Common error messages and solutions:

| Error | Solution |
|-------|----------|
| IP not whitelisted | Add your IP in Network Access |
| Authentication failed | Check username/password in `.env` |
| Cluster paused | Resume cluster in Atlas dashboard |
| Timeout | Check internet connection |

## ✅ Success Checklist

- [ ] IP whitelisted in MongoDB Atlas
- [ ] Cluster is active (not paused)
- [ ] Credentials verified in `.env`
- [ ] Server restarted after changes
- [ ] See "Connected to MongoDB Database" message

---

**Once MongoDB is connected, your app is fully functional!** 🎉
