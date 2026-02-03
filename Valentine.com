<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>For My Valentine Viraj</title>
    <style>
        :root {
            --pink: #ffb7c5;
            --dark-pink: #ff4d6d;
            --white: #fff0f3;
        }

        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--pink);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            color: #333;
        }

        .container {
            background: var(--white);
            width: 90%;
            max-width: 400px;
            padding: 30px;
            border-radius: 20px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
            text-align: center;
            display: none; /* Hidden by default */
        }

        .active { display: block; }

        img { width: 150px; border-radius: 10px; margin-bottom: 15px; }

        h1 { font-size: 1.5rem; color: var(--dark-pink); }

        button {
            background: var(--dark-pink);
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 50px;
            font-weight: bold;
            cursor: pointer;
            margin-top: 15px;
            transition: transform 0.2s;
        }

        button:hover { transform: scale(1.05); }

        /* Gifts/Quiz Styles */
        .grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 10px; margin-top: 20px; }
        .card { background: white; border: 2px solid var(--pink); border-radius: 10px; padding: 10px; cursor: pointer; }
        .quiz-option { 
            display: block; width: 100%; margin: 10px 0; padding: 10px; 
            border: 1px solid #ccc; border-radius: 5px; background: white;
        }
        
        /* Gallery */
        .gallery { display: grid; grid-template-columns: 1fr 1fr; gap: 10px; }
        .gallery-item { font-size: 0.8rem; font-weight: bold; }
        .gallery img { width: 100%; height: 100px; object-fit: cover; }
    </style>
</head>
<body>

    <div id="start" class="container active">
        <img src="https://media.giphy.com/media/v1.Y2lkPTc5MGI3NjExOHpueGZ4eHh4eHh4eHh4eHh4eHh4eHh4eHh4eHh4eHh4eHh4JmVwPXYxX2ludGVybmFsX2dpZl9ieV9pZCZjdD1z/K96dWImE5fR05i8t1C/giphy.gif" alt="Cute Cat">
        <h1>See This 🥺</h1>
        <p>Life is an incredible journey and I want to spend every single second of it with you.</p>
        <button onclick="showSection('welcome')">YES .</button>
    </div>

    <div id="welcome" class="container">
        <img src="https://media.giphy.com/media/v1.Y2lkPTc5MGI3NjExbnZueGZ4eHh4eHh4eHh4eHh4eHh4eHh4eHh4eHh4eHh4eHh4JmVwPXYxX2ludGVybmFsX2dpZl9ieV9pZCZjdD1z/v6aOjy0QJD1YOYuXqZ/giphy.gif" alt="Love">
        <h1>Happy Valentine Day Viraj! 💍</h1>
        <p>Every second with you is a celebration. You are the spark that makes my world brighter!</p>
        <button onclick="showSection('gifts')">SEE MY GIFTS -></button>
    </div>

    <div id="gifts" class="container">
        <h1>Something for You</h1>
        <div class="grid">
            <div class="card" onclick="showSection('quiz')">🎁<br>Gift 1</div>
            <div class="card" onclick="showSection('quiz')">🎁<br>Gift 2</div>
            <div class="card" onclick="showSection('quiz')">🎁<br>Gift 3</div>
        </div>
        <button onclick="showSection('quiz')">Finish -></button>
    </div>

    <div id="quiz" class="container">
        <h1>Quiz for you 🙃</h1>
        <p>Who is the absolute "Boss" in this relationship?</p>
        <button class="quiz-option" onclick="alert('Try again! 😉')">Obviously You</button>
        <button class="quiz-option" onclick="showSection('letter')">Me (You!)</button>
        <button class="quiz-option" onclick="alert('Wrong! lol')">My Mom</button>
    </div>

    <div id="letter" class="container">
        <h1>A Letter For You 🥺</h1>
        <p style="text-align: left; font-size: 0.9rem;">
            My Baby,<br><br>
            Thank you for being my person. I want to hold your hand through every smash. You are my home, you are my everything, and I love you so so much. No one can replace you from my heart.<br><br>
            Forever yours, ❤️
        </p>
        <button onclick="showSection('gallery')">Next -></button>
    </div>

    <div id="gallery" class="container">
        <h1>Look at this cutie 🤤</h1>
        <div class="gallery">
            <div class="gallery-item"><img src="https://via.placeholder.com/150" alt="Pic1"><br>Sweet Hello</div>
            <div class="gallery-item"><img src="https://via.placeholder.com/150" alt="Pic2"><br>True Smile</div>
            <div class="gallery-item"><img src="https://via.placeholder.com/150" alt="Pic3"><br>Perfect Day</div>
            <div class="gallery-item"><img src="https://via.placeholder.com/150" alt="Pic4"><br>Forever Us</div>
        </div>
        <button onclick="alert('I Love You Viraj!')">Finish ❤️</button>
    </div>

    <script>
        function showSection(id) {
            // Hide all containers
            document.querySelectorAll('.container').forEach(c => c.classList.remove('active'));
            // Show the selected one
            document.getElementById(id).classList.add('active');
        }
    </script>
</body>
</html>
