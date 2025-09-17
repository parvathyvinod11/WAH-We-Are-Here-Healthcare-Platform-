<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Donors Result</title>
<style>
body{
background-image:url("https://png.pngtree.com/background/20220716/original/pngtree-creative-simple-background-design-of-world-blood-donation-day-picture-image_1645341.jpg");
background-repat:no-repeat;
background-size: cover; 
}
    table {
        width: 75%;
        border: 1px solid #000;
        border-collapse: collapse;
        margin: 20px 0;
    }

    th, td {
        border: 1px solid #000;
        padding: 8px;
        text-align: left;
    }

    caption {
        font-size: 1.2em;
        font-weight: bold;
        margin-bottom: 10px;
    }
</style>
</head>
<body>

<%
    String[] columnNames = (String[]) request.getAttribute("columnNames");
    String resultData = (String) request.getAttribute("resultData");
%>

<table>
    <caption>The List of Blood Donors:</caption>
    <thead>
        <tr>
           <% if (columnNames != null) {
                for (String columnName : columnNames) {
                   
            %>
                        <th><%= columnName %></th>
            <%      
                }
            } %>
        </tr>
    </thead>
    <tbody>
        <%= resultData %>
    </tbody>
</table>

</body>
</html>
    