<!DOCTYPE html>
<?php   require_once("assets.php")?>

<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="theme.js"></script>
</head>
<body>
    <?php require_once("usefullThings/_nav.php") ?>
    <?php require_once("usefullThings/_header.php") ?>
    <?php
    if(isset($_SESSION['mess']) && $_SESSION['mess']!=""){
        echo $_SESSION['mess'] ?> Logged in as: <?php echo $_SESSION['user'];
    }
    ?>
    <main class="indexMain">
        <section>
            <h1>Study</h1>
            <p>You can study both math and physics at many different levels, works great for both first time learners and for people who just want to do some repetitions before a test. Can also be used to just check random information. </p>
            <a href="study.php">Study</a>
        </section>
        <section>
            <h1>WELCOME</h1>
            <p>Welcome to MaPhy, a place to study math and physics.</p>
            <p>Here you can study everything from the basics to the more advanced topics. If you have any questions you can create discussions in the discussions tab, you can also write messages in already created chats.  </p> 
        </section>
        <section>
            <h1>Discuss</h1>
            <p>Sometimes studying by yourself is not enough. If you have any questions you can create discussions or you can talk with other people about whatevery you want, math or physics related.  </p>
            <a href="discuss.php">Discuss</a>
        </section>
    </main>
    <?php require_once("usefullThings/_footer.php") ?>
</body>
</html>