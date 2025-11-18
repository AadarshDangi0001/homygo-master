// Simple test server to verify Express is working
const express = require("express");
const path = require("path");
const ejsMate = require("ejs-mate");

const app = express();

// View engine setup
app.set("view engine", "ejs");
app.set("views", path.join(__dirname, "views"));
app.engine("ejs", ejsMate);

// Static files
app.use(express.static("public"));

// Test route
app.get("/", (req, res) => {
  res.send(`
    <h1>✅ Server is Working!</h1>
    <p>Your Express server is running correctly.</p>
    <h2>Next Steps:</h2>
    <ol>
      <li>Fix MongoDB connection (see SETUP_GUIDE.md)</li>
      <li>Whitelist your IP in MongoDB Atlas</li>
      <li>Run: <code>npm start</code></li>
    </ol>
    <h3>Quick Links:</h3>
    <ul>
      <li><a href="/test-login">Test Login Page</a></li>
      <li><a href="/test-about">Test About Page</a></li>
    </ul>
  `);
});

app.get("/test-login", (req, res) => {
  try {
    res.render("login.ejs");
  } catch (err) {
    res.send("Error rendering login page: " + err.message);
  }
});

app.get("/test-about", (req, res) => {
  try {
    res.render("about.ejs");
  } catch (err) {
    res.send("Error rendering about page: " + err.message);
  }
});

app.listen(8080, () => {
  console.log("✅ Test server running on http://localhost:8080");
  console.log("📝 This confirms Express is working");
  console.log("🔧 Now fix MongoDB connection to run the full app");
});
