<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 <%@ page import="jakarta.servlet.http.HttpSession" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Welcome</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
<link rel="stylesheet" type="text/css" href="welcome.css">
</head>
<body>
 <%
        // Retrieve the session object
        HttpSession session1 = request.getSession(false);

        // Check if the session is not null and the username attribute is set
        if (session1 != null && session1.getAttribute("username") != null) {
            // Get the username from the session
            String username = (String) session.getAttribute("username");
    %>
    <div class="logout-container">
  <a href="logout.jsp" class="logout-btn">Logout</a>
</div> 
    
    <center>
       <h1>Welcome <%= username %>!</h1>
       </center>
      <div class="container">       
   <div class="row">
     <a href="bloodonation.jsp" class="box">
     <i class="fas fa-tint" style="color: red;"></i>blood donation</a>
       <a href="search.html" class="box">
        <i class="fas fa-search " style="color: green;"></i>Blood donors </a>
          <a href="medicalagencies.html" class="box">
          <i class="fas fa-hospital" style="color: blue;"></i>Stockist point</a>  
       
    </div>
    <div class="row">
            <a href="pharmacy.html" class="box"><i class="fas fa-pills" style="color: orange;"></i>Pharmacy</a>
            <a href="MoneyDonation.html" class="box"><i class="fas fa-donate" style="color: brown;"></i>Donation</a>
            <a href="camps.html" class="box"><i class="fas fa-medkit" style="color: #FF69B4;"></i>Health camps</a>     
    </div>
    </div>


    <%
        } else {
            // Redirect to the login page if the session is not valid
            response.sendRedirect("loginreg.jsp");
        }
    %>


</body>
</html>