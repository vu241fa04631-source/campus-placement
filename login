<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Campus Placement - Login</title>

<style>
body{
margin:0;
font-family:'Segoe UI',sans-serif;
background:linear-gradient(to right,#667eea,#764ba2);
display:flex;
justify-content:center;
align-items:center;
height:100vh;
}

.container{
background:white;
width:400px;
padding:30px;
border-radius:10px;
box-shadow:0 5px 15px rgba(0,0,0,0.3);
}

h2{
text-align:center;
margin-bottom:20px;
}

input,select{
width:100%;
padding:10px;
margin:8px 0;
border-radius:5px;
border:1px solid #ccc;
}

button{
width:100%;
padding:10px;
margin-top:10px;
border:none;
background:#667eea;
color:white;
border-radius:5px;
cursor:pointer;
}

button:hover{
background:#5a67d8;
}

.toggle{
text-align:center;
margin-top:15px;
cursor:pointer;
color:#667eea;
font-size:14px;
}

.message{
text-align:center;
margin-top:10px;
color:red;
}
</style>
</head>

<body>

<div class="container">

<h2 id="formTitle">Login</h2>

<form id="authForm">

<select id="role" required>
<option value="">Select Role</option>
<option value="student">Student</option>
<option value="admin">Admin</option>
</select>

<input type="text" id="nameField" placeholder="Full Name (For Registration)" style="display:none;">
<input type="email" id="email" placeholder="Email" required>
<input type="password" id="password" placeholder="Password" required>

<button type="submit" id="submitBtn">Login</button>

</form>

<div class="toggle" onclick="toggleForm()">New User? Register Here</div>

<p class="message" id="message"></p>

</div>

<script>

let isRegister=false;

// Get stored users
let users=JSON.parse(localStorage.getItem("users"))||[];

// Toggle Login / Register
function toggleForm(){
isRegister=!isRegister;

document.getElementById("formTitle").innerText=isRegister?"Register":"Login";
document.getElementById("submitBtn").innerText=isRegister?"Register":"Login";
document.getElementById("nameField").style.display=isRegister?"block":"none";
document.querySelector(".toggle").innerText=isRegister?
"Already Registered? Sign In":
"New User? Register Here";

document.getElementById("message").innerText="";
}

// Submit Form
document.getElementById("authForm").addEventListener("submit",function(e){
e.preventDefault();

let role=document.getElementById("role").value;
let name=document.getElementById("nameField").value;
let email=document.getElementById("email").value;
let password=document.getElementById("password").value;

if(role===""){
document.getElementById("message").innerText="Please select role!";
return;
}

// ================= REGISTER =================
if(isRegister){

let existing=users.find(u=>u.email===email && u.role===role);

if(existing){
document.getElementById("message").innerText="User already registered!";
return;
}

users.push({name,email,password,role});
localStorage.setItem("users",JSON.stringify(users));

alert(role.charAt(0).toUpperCase()+role.slice(1)+" Registered Successfully!");
toggleForm();
}

// ================= LOGIN =================
else{

let valid=users.find(u=>u.email===email && u.password===password && u.role===role);

if(valid){

localStorage.setItem("loggedInUser",JSON.stringify(valid));

alert(role.charAt(0).toUpperCase()+role.slice(1)+" Login Successful!");

// Redirect to main system
window.location.href="index.html";

}else{
document.getElementById("message").innerText="Invalid Credentials!";
}

}

});

</script>

</body>
</html>
