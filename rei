<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>ᜇᜁᜃ᜕ᜐᜒᜁ DAEXI</title>

<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@600&family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Poppins,sans-serif;
}

body{

background:#f7f4ef;
color:#222;
display:flex;
justify-content:center;
padding:40px;

}

.container{

width:100%;
max-width:1200px;

}

h1{

font-family:"Cormorant Garamond",serif;
font-size:60px;
text-align:center;

}

.subtitle{

text-align:center;
margin-top:5px;
color:#777;
margin-bottom:40px;

}

.card{

background:white;
border-radius:20px;
padding:25px;
box-shadow:0 15px 40px rgba(0,0,0,.08);

}

.controls{

display:flex;
justify-content:center;
gap:50px;
margin-bottom:25px;
flex-wrap:wrap;

}

.group h3{

margin-bottom:10px;

}

button{

padding:10px 18px;
border:none;
border-radius:10px;
background:#111;
color:white;
cursor:pointer;
margin:5px;
transition:.3s;

}

button:hover{

background:#b79d6a;

}

.selected{

background:#b79d6a;

}

.camera{

display:flex;
justify-content:center;

}

video{

width:850px;
max-width:100%;
aspect-ratio:16/9;
object-fit:cover;
border-radius:15px;
background:black;

}

.count{

font-size:70px;
font-weight:bold;
text-align:center;
margin:20px;

}

.preview{

display:grid;
gap:10px;
margin-top:30px;

}

.preview img{

width:100%;
border-radius:10px;

}

.download{

margin-top:20px;
text-align:center;

}

</style>
</head>

<body>

<div class="container">

<h1>ᜇᜁᜃ᜕ᜐᜒᜁ DAEXI</h1>
<div class="subtitle">Elegant Digital Photobooth</div>

<div class="card">

<div class="controls">

<div class="group">

<h3>Layout</h3>

<button onclick="setGrid(1)">1</button>
<button onclick="setGrid(2)">2</button>
<button onclick="setGrid(3)">3</button>
<button onclick="setGrid(4)">4</button>

</div>

<div class="group">

<h3>Timer</h3>

<button onclick="setTimer(3)">3s</button>
<button onclick="setTimer(5)">5s</button>
<button onclick="setTimer(10)">10s</button>

</div>

<div class="group">

<h3>Capture</h3>

<button onclick="startCapture()">Start Session</button>

</div>

</div>

<div class="camera">

<video id="video" autoplay playsinline></video>

</div>

<div class="count" id="count"></div>

<div id="preview" class="preview"></div>

<div class="download">
<button onclick="downloadStrip()">Download Strip</button>
</div>

</div>

</div>

<canvas id="canvas" style="display:none;"></canvas>

<script>

let video=document.getElementById("video");
let canvas=document.getElementById("canvas");
let ctx=canvas.getContext("2d");

let timer=3;
let grid=4;
let photos=[];

navigator.mediaDevices.getUserMedia({video:true})
.then(stream=>{
video.srcObject=stream;
});

function setTimer(t){
timer=t;
}

function setGrid(g){
grid=g;
}

function sleep(ms){
return new Promise(r=>setTimeout(r,ms));
}

async function startCapture(){

photos=[];

document.getElementById("preview").innerHTML="";

for(let i=0;i<grid;i++){

for(let c=timer;c>0;c--){

document.getElementById("count").innerHTML=c;
await sleep(1000);

}

document.getElementById("count").innerHTML="📸";

await sleep(500);

capture();

}

document.getElementById("count").innerHTML="Done";

showPreview();

}

function capture(){

canvas.width=video.videoWidth;
canvas.height=video.videoHeight;

ctx.drawImage(video,0,0);

photos.push(canvas.toDataURL());

}

function showPreview(){

let p=document.getElementById("preview");

p.style.gridTemplateColumns="1fr";

photos.forEach(src=>{

let img=document.createElement("img");

img.src=src;

p.appendChild(img);

});

}

function downloadStrip(){

if(photos.length==0)return;

let out=document.createElement("canvas");

let octx=out.getContext("2d");

const w=600;
const h=450;

out.width=w;
out.height=h*photos.length;

photos.forEach((src,i)=>{

let img=new Image();

img.src=src;

img.onload=()=>{

octx.fillStyle="#fff";
octx.fillRect(0,0,out.width,out.height);

octx.drawImage(img,0,i*h,w,h);

if(i==photos.length-1){

let a=document.createElement("a");

a.href=out.toDataURL("image/png");

a.download="DAEXI-Photobooth.png";

a.click();

}

}

});

}

</script>

</body>
</html>
