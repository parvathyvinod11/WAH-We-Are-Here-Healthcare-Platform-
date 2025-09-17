<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <title>Blood Donation</title>
    <style>
       /* Resetting default styles */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    line-height: 1.6;
}

header {
    background-color: #f44336;
    padding: 10px 20px; /* Increased padding for better spacing */
    display: flex;
    justify-content: space-between;
    align-items: center;
}

nav ul {
    list-style-type: none;
    display: flex;
}

nav ul li {
    margin-right: 20px;
}

nav ul li:first-child {
    margin-right: 20px; /* Pushes Home button to the left */
}

nav ul li a {
    text-decoration: none;
    color: #fff;
}

.banner {
    text-align: center;
    margin-top: 20px;
}

.banner img {
    max-width: 100%;
}

.mission {
    background-color: #f9f9f9; /* Background color */
    padding: 20px; /* Padding for the mission statement */
    margin-top: 20px; /* Top margin */
    margin-bottom: 20px; /* Bottom margin */
    border-left: 5px solid #f44336; /* Left border color */
}

.mission h2 {
    color: #f44336;
    margin-bottom: 10px;
}



footer {
    background-color: #333;
    color: #fff;
    text-align: center;
    padding: 10px;
}

.container {
    width: 50%;
    margin: 50px auto;
    padding: 20px;
    border: 1px solid #ccc;
    border-radius: 10px;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
}

.container h2 {
    text-align: center;
    margin-bottom: 20px;
}

.form-group {
    margin-bottom: 20px;
}

.form-group label {
    display: block;
    font-weight: bold;
}

.form-group input[type="text"],
.form-group input[type="email"],
.form-group input[type="phone"],
.form-group input[type="menu"] {
    width: 100%;
    padding: 10px;
    border: 1px solid #ccc;
    border-radius: 5px;
    outline: none;
}

.form-group input[type="submit"] {
    background-color: #f44336;
    color: #fff;
    border: none;
    border-radius: 5px;
    padding: 10px 20px;
    cursor: pointer;
}

.form-group input[type="submit"]:hover {
    background-color: #d32f2f;
}

.why-donate, .how-to-donate {
    background-color: #f9f9f9;
    padding: 20px;
    margin-top: 20px;
}

.why-donate h2, .how-to-donate h2 {
    color: #f44336;
    margin-bottom: 10px;
}

.why-donate ul, .how-to-donate ol {
    list-style-type: none;
}

.why-donate ul li::before,
.how-to-donate ol li::before {
    font-family: "Font Awesome 5 Free";
    margin-right: 10px;
    color: #f44336;
}

.why-donate ul li::before {
    content: "\f004"; /* Icon code for heart */
}

.how-to-donate ol li::before {
    content: "\f00c"; /* Icon code for check */
}
    </style>

</head>
<body>
<header>
    
    <nav>
        <ul>
            <li><a href="welcome.jsp">Home</a></li>
            <li><a href="logout.jsp">Logout</a></li>
        </ul>
    </nav>
</header>

<section class="banner">
    <h1>Welcome to Blood Donation</h1>
</section>

<section class="mission">
    <h2>Mission Statement</h2>
    <p>At Blood Donation Organization, we're dedicated to saving lives through blood donation. Join us in our mission to provide lifesaving blood to those in need.</p>
</section>

<center>
    <img src="https://miro.medium.com/v2/resize:fit:1400/1*LrRIFrplsmGYko_JImnUHw.jpeg" width="400px",height="400px">
</center>

<div class="container">
    <h2>Donor Registration</h2>
    <form action="Donorser" method="post">
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" required>
        </div>
        <div class="form-group">
            <label for="age">Age:</label>
            <input type="number" id="age" name="age" required>
        </div>
        <div class="form-group">
            <label for="phone">Phone Number:</label>
            <input type="number" id="phone" name="phone" required>
        </div>
        <div class="form-group">
            <label for="father_name">Father's Name:</label>
            <input type="text" id="father_name" name="father_name" required>
        </div>
        <div class="form-group">
            <label for="city">City:</label>
            <input type="text" id="city" name="city" required>
        </div>
        <div class="form-group">
            <label for="blood_group">Blood Group:</label>
            <select id="blood_group" name="blood_group" required>
                <option value="">Select</option>
                <option value="A+">A+</option>
                <option value="A-">A-</option>
                <option value="B+">B+</option>
                <option value="B-">B-</option>
                <option value="AB+">AB+</option>
                <option value="AB-">AB-</option>
                <option value="O+">O+</option>
                <option value="O-">O-</option>
            </select>
        </div>
        <div class="form-group">
            <input type="submit" value="Register">
        </div>
    </form>
</div>

<section class="why-donate">
    <h2>Why Donate Blood?</h2>
    <ul>
        <li>Save lives</li>
        <li>Support those undergoing medical treatment</li>
        <li>Give back to your community</li>
    </ul>
</section>

<section class="how-to-donate">
    <h2>How to Donate</h2>
    <ol>
        <li>Register With Us.</li>
        <li>When our users are in need of blood you will be contacted.</li>
    </ol>
</section>

<footer>
    <p>&copy; 2024 WAH. All rights reserved.</p>
</footer>

<% String error = request.getParameter("error");
   if (error != null && error.equals("1")) { %>
    <p style="color: red;">Registration failed. Please try again.</p>
<% } %>
</body>
</html>
