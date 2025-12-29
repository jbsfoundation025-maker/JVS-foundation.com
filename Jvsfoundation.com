<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>JVS Foundation</title>

<style>
body {
  margin: 0;
  font-family: Arial, sans-serif;
  background: #f4f6f9;
}
header {
  background: #0a7c5f;
  color: white;
  text-align: center;
  padding: 18px;
}
.container {
  padding: 15px;
}
.card {
  background: white;
  border-radius: 12px;
  padding: 15px;
  margin-bottom: 15px;
  box-shadow: 0 2px 6px rgba(0,0,0,0.1);
}
button {
  width: 100%;
  padding: 12px;
  background: #0a7c5f;
  color: white;
  border: none;
  border-radius: 8px;
  font-size: 16px;
}
.lang {
  background: white;
  color: #0a7c5f;
  margin-top: 10px;
}
.gallery img {
  width: 100%;
  border-radius: 8px;
  margin-bottom: 10px;
}
.footer {
  text-align: center;
  font-size: 14px;
  color: #555;
  padding: 15px;
}
</style>
</head>

<body>

<header>
<h2 id="title">JVS Foundation</h2>
<p id="subtitle">Purba Jopea Jiban Vikash Samridhi Foundation</p>
<button class="lang" onclick="toggleLang()">English / Assamese</button>
</header>

<div class="container">

<div class="card">
<h3 id="about">About Us</h3>
<p id="aboutText">
JVS Foundation is a non-profit organization working for education, rural development,
health, and social welfare.
</p>
</div>

<div class="card">
<h3>Leadership</h3>
<p>
<b>Chief Founder & Secretary:</b> Jikibur Rahman<br>
<b>President:</b> Lutfor Rahman
</p>
</div>

<div class="card">
<h3 id="aims">Our Aims</h3>
<ul id="aimList">
<li>Education</li>
<li>Rural Development</li>
<li>Health</li>
<li>Social Welfare</li>
</ul>
</div>

<div class="card">
<h3>Donate</h3>
<p><b>UPI ID:</b> 9126561167@navi axis</p>
<img src="upi-qr.jpg" alt="UPI QR" width="100%">
<br><br>
<button onclick="alert('Thank you for supporting JVS Foundation')">Donate Now</button>
</div>

<div class="card">
<h3>Gallery</h3>
<div class="gallery">
<img src="photo1.jpg">
<img src="photo2.jpg">
<img src="photo3.jpg">
</div>
</div>

<div class="card">
<h3>Contact</h3>
<p>
📧 jvsfoundation25@gmail.com<br>
📞 9126561167<br><br>
Village: Purba Jopea<br>
PO: Madrasa Para<br>
PS: Mererchar<br>
District: Bongaigaon<br>
State: Assam – 783384
</p>
</div>

</div>

<div class="footer">
© 2025 JVS Foundation | Together We Can Make a Difference
</div>

<script>
let en = true;
function toggleLang() {
  if (en) {
    document.getElementById("title").innerText = "JVS ফাউণ্ডেশ্যন";
    document.getElementById("aboutText").innerText =
    "JVS ফাউণ্ডেশ্যনে শিক্ষা, গ্ৰাম উন্নয়ন, স্বাস্থ্য আৰু সামাজিক কল্যাণৰ বাবে কাম কৰে।";
    en = false;
  } else {
    location.reload();
  }
}
</script>

</body>
</html>
