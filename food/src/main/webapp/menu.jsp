<%@ page import="java.util.List" %>
<%@ page import="com.food.model.Menu" %>
<%@ page import="com.food.model.Review" %>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Menu</title>

<style>

body{
font-family:'Segoe UI', sans-serif;
background:#f4f6f9;
margin:0;
}

.container{
width:95%;
margin:auto;
}

h1{
text-align:center;
color:#333;
margin:30px 0;
}

.card{
width:320px;
display:inline-block;
vertical-align:top;
margin:15px;
background:white;
border-radius:15px;
overflow:hidden;
box-shadow:0 4px 15px rgba(0,0,0,0.15);
transition:0.3s;
}

.card:hover{
transform:translateY(-8px);
box-shadow:0 8px 25px rgba(0,0,0,0.25);
}

.card img{
width:100%;
height:220px;
object-fit:cover;
}

.card-content{
padding:15px;
}

.card h2{
color:#333;
margin-bottom:10px;
}

.description{
color:#666;
min-height:50px;
}

.price{
color:#28a745;
font-size:22px;
font-weight:bold;
margin:15px 0;
}

.quantity{
width:70px;
padding:8px;
border:1px solid #ccc;
border-radius:6px;
}

.button{
background:#ff6b35;
color:white;
border:none;
padding:12px 18px;
border-radius:8px;
cursor:pointer;
font-weight:bold;
transition:0.3s;
}

.button:hover{
background:#e85a24;
}

.navbar{
background:#28a745;
padding:15px;
text-align:right;
}

.navbar a{
color:white;
text-decoration:none;
font-weight:bold;
}
.rating-box{
background:white;
padding:20px;
margin:20px auto;
border-radius:15px;
box-shadow:0 4px 15px rgba(0,0,0,0.1);
text-align:center;
max-width:500px;
}

.avg-rating{
font-size:32px;
font-weight:bold;
color:#ff9800;
}

.review-section{
margin-top:50px;
}

.review-card{
background:white;
padding:15px;
margin:15px 0;
border-radius:12px;
box-shadow:0 2px 10px rgba(0,0,0,0.1);
}

.review-rating{
color:#ff9800;
font-size:18px;
font-weight:bold;
}

.review-comment{
margin-top:8px;
color:#555;
}

</style>

</head>

<body>
<div class="navbar">

<a href="cart.jsp"
style="color:white;text-decoration:none;margin-right:20px;">

Cart

</a>

<a href="logout"
style="color:white;text-decoration:none;">

Logout

</a>

</div>
<div class="container">

<h1>Restaurant Menu</h1>


<%
Double avgRating =
(Double)request.getAttribute(
        "avgRating");
%>

<div class="rating-box">

<h2>Customer Rating</h2>

<div class="avg-rating">

Average Rating = <%=avgRating%>

</div>

</div>

<%

List<Menu> menuList =
(List<Menu>)
request.getAttribute(
        "menuList");

if(menuList != null){

for(Menu menu : menuList){
%>

<div class="card">

<img
src="<%=request.getContextPath()%>/<%=menu.getImagePath()%>"
alt="Menu Item">

<h2>
<%=menu.getItemName()%>
</h2>

<p>
<%=menu.getDescription()%>
</p>

<p>

Price :

&#8377; <%=menu.getPrice()%>

</p>

<form action="cart"
method="post">

<input
type="hidden"
name="menuId"
value="<%=menu.getMenuId()%>">

<input
type="number"
name="quantity"
value="1"
min="1">

<br><br>

<input
class="button"
type="submit"
value="Add To Cart">

</form>

</div>

<%
}
}
%>
<div class="review-section">

<h1>Customer Reviews</h1>
<p>
Reviews Object =
<%=request.getAttribute("reviews")%>
</p>

<p>
Average Rating =
<%=request.getAttribute("avgRating")%>
</p>

<%

List<Review> reviews =
(List<Review>)
request.getAttribute(
        "reviews");

if(reviews != null &&
   !reviews.isEmpty()){

for(Review review : reviews){

%>

<div class="review-card">

<div class="review-rating">

<%=review.getRating()%>/5 Stars

</div>

<div class="review-comment">

<%=review.getComment()%>

</div>

</div>

<%
}
}
else{
%>

<div class="review-card">

No reviews yet.
Be the first customer to review!

</div>

<%
}
%>

</div>

</div>

</body>
</html>