<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Date Planner 💖</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">

<style>
*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Poppins,sans-serif;
}

body{
height:100vh;
display:flex;
justify-content:center;
align-items:center;
background:linear-gradient(135deg,#ffd6e8,#ffeef6,#fff7fb);
overflow:hidden;
}

body::before{
content:"💖 💗 💕 💓 💞";
position:absolute;
font-size:50px;
opacity:.08;
animation:float 15s linear infinite;
white-space:nowrap;
}

@keyframes float{
0%{transform:translateY(100vh);}
100%{transform:translateY(-120vh);}
}

.card{
width:360px;
background:white;
padding:35px;
border-radius:25px;
box-shadow:0 15px 40px rgba(255,105,180,.25);
text-align:center;
animation:pop .6s ease;
z-index:5;
}

@keyframes pop{
from{
transform:scale(.8);
opacity:0;
}
to{
transform:scale(1);
opacity:1;
}
}

h1{
color:#ff5d9e;
margin-bottom:10px;
}

p{
color:#666;
margin-bottom:25px;
}

input{
width:100%;
padding:13px;
margin:10px 0;
border:none;
border-radius:12px;
background:#fff1f7;
font-size:15px;
}

button{
margin-top:15px;
width:100%;
padding:14px;
border:none;
border-radius:14px;
background:#ff5d9e;
color:white;
font-size:16px;
cursor:pointer;
transition:.3s;
}

button:hover{
transform:scale(1.04);
background:#ff3d88;
}

#success{
display:none;
}

.big{
font-size:70px;
margin-bottom:15px;
animation:bounce 1s infinite alternate;
}

@keyframes bounce{
to{
transform:translateY(-8px);
}
}
</style>
</head>

<body>

<div class="card" id="formCard">

<h1>💌 Pick Our Date</h1>

<p>Fill this in so we can plan something together!</p>

<input type="date">

<input type="time">

<input type="text" placeholder="Where should we go?">

<button onclick="done()">Let's Go ❤️</button>

</div>

<div class="card" id="success">

<div class="big">🥹💖</div>

<h1>It's a Date!</h1>

<p>I can't wait ❤️</p>

</div>

<script>

function done(){

document.getElementById("formCard").style.display="none";
document.getElementById("success").style.display="block";

}

</script>

</body>
</html>
