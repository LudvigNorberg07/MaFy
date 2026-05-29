<!DOCTYPE html>
<?php
require_once("assets.php");
?>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/discuss.css">
    <link rel="stylesheet" href="css/style.css">
    <title>Document</title>
</head>
<body>
    <?php require_once("usefullThings/_nav.php")?>
    <?php require_once("usefullThings/_header.php")?>
    <main class="discussMain">
        <h1 class="studyHeader">Information used for Studying</h1>
        <details class="expand">
            <summary class="title">Addition/Subtraction</summary>
        <p>Addition is about adding two or more numbers together. For example, 1+1=2</p>
        <p>Subtraction is about taking away a certain amount from another number. For example, 1-1=0</p>
        </details>
        <details class="expand">
            <summary class="title">Multiplication/Division</summary>
        <p>Multiplication is about adding the same number to itself multiple times. For example, 3*3 = 3+3+3 = 9</p>
        <p>Division is about splitting something into equal amounts. For example, if 4 people share 8 pieces of candy, the division is 8/4 = 2 pieces of candy each</p>
        </details>
        <details class="expand">
            <summary class="title">Logarithms/Exponents</summary>
        <p>Exponents are about multiplying a number by itself multiple times. For example, 3^3 = 3*3*3 = 27</p>
        <p>Logarithms are about finding the exponent a base must be raised to. For example, 10^x = 100, where x = 2</p>
        </details>
        <details class="expand">
            <summary class="title">Classical Physics</summary>
        <p>Classical physics is about understanding the world at our scale, meaning the speeds, times, and sizes that we normally encounter. For example, it can be used to calculate how fast a car is moving, or how much energy is needed to lift or move something.</p>
        <p>Common formulas: E = 0.5 * m * v^2, s = v * t</p>
        </details>
        <details class="expand">
            <summary class="title">Modern Physics</summary>
        <p>Modern physics is about understanding things that we cannot directly experience or see. This can involve tiny atoms and how they behave, speeds approaching the speed of light, or what happens when temperatures move toward absolute zero, where all motion stops.</p>
        <p>Common formulas include time dilation, length contraction, and the most famous physics formula of all, E = mc^2</p>
        </details>
    </main>
    <?php require_once("usefullThings/_footer.php")?>
</body>
</html>