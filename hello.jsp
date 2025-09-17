<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Confirmation</title>
<style>
  body {
   font-family: 'Arial', sans-serif;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    height: 100vh;
    background-image: url("images/thanks.jpg");
    background-repeat: no-repeat;
    background-size: cover;
    background-position: center center;
  }
  .container {
    margin: 20px auto;
    padding: 20px;
    border: 1px solid #ccc;
    border-radius: 10px;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
    width: 50%;
    background-color: rgba(255, 255, 255, 0.9); /* Add transparency to the container */
  }
  .header {
    display: flex;
    justify-content: space-between;
    align-items: center ;
    margin-bottom: 20px;
  }
  .options a {
    text-decoration: none;
    color: #333;
    padding: 5px 10px;
    border-radius: 5px;
    background-color: #f44336;
    transition: background-color 0.3s ease;
  }
  .options a:hover {
    background-color: #d32f2f; /* Darken the background color on hover */
  }
  .message-box {
    background-color: #f9f9f9;
    padding: 20px;
    border-radius: 5px;
    text-align:center;
  }
</style>

</head>
<body>
<div class="container">
  <div class="header">
    <div class="options">
      <a href="welcome.jsp">Home</a>
      <a href="logout.jsp">Logout</a>
    </div>
  </div>
  <div class="message-box">
    <h3>THANK YOU!!</h3><p>for your incredible act of donating blood, you're truly making a difference. Your generosity and compassion are greatly appreciated.</p>
  </div>
</div>

</body>
</html>