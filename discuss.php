<!DOCTYPE html>
<?php
require_once("assets.php");

//Skickar meddelandet i databasen
if(isset($_POST['sendmsg'])){
    $message=fix($_POST['msg']);
    $userid=$_SESSION['id'];
    $chatid=$_POST['chatid'];
    $sql="INSERT INTO messages (userid,message,chatid) VALUES ($userid,'$message',$chatid)";
    $result=mysqli_query($conn, $sql);
    header("Location: discuss.php#msg".$chatid);
    exit();
}
if(islevel(10)){
    if(isset($_GET['vote'])){
        $chatid=intval($_GET['id']);
        $userid=intval($_SESSION['id']);
        $sql = "SELECT * FROM ratings WHERE (chatid=$chatid AND userid=$userid)";
        $result = mysqli_query($conn, $sql);
        if(mysqli_num_rows($result)===1){
            if($_GET['vote']=="up"){
                $rating = 1;
                $sql="UPDATE ratings SET rating=$rating WHERE (chatid=$chatid AND userid=$userid)";
                $result=mysqli_query($conn, $sql);
                header("Location: discuss.php#chat" .$chatid);
            }elseif($_GET['vote']=="down"){
                $rating = -1;
                $sql="UPDATE ratings SET rating=$rating WHERE (chatid=$chatid AND userid=$userid)";
                $result=mysqli_query($conn, $sql);
                header("Location: discuss.php#chat" .$chatid);
            }else{
                header("Location: discuss.php#chat" .$chatid);
            }
        }else{
            if($_GET['vote']=="up"){
                $rating = 1;
                $sql="INSERT INTO ratings (chatid,userid,rating) VALUES ($chatid,$userid,$rating)";
                $result=mysqli_query($conn, $sql);
                header("Location: discuss.php#chat" .$chatid);
            }elseif($_GET['vote']=="down"){
                $rating = -1;
                $sql="INSERT INTO ratings (chatid,userid,rating) VALUES ($chatid,$userid,$rating)";
                $result=mysqli_query($conn, $sql);
                header("Location: discuss.php#chat" .$chatid);
            }else{
                header("Location: discuss.php#chat" .$chatid);
            }
        }
    }
}
?>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/discuss.css">
    <script src="theme.js"></script>
</head>
<body>
    <?php require_once("usefullThings/_nav.php")?>
    <?php require_once("usefullThings/_header.php")?>

    <main class="discussMain">

        <a href="CreateDiscussion.php" class="NewDisc">New Discussion</a>

        <!--Hämtar alla chattar-->
        <?php
        $sql = "SELECT chat.*, COALESCE(SUM(ratings.rating), 0) AS total_rating 
                FROM chat 
                LEFT JOIN ratings ON chat.id = ratings.chatid 
                GROUP BY chat.id 
                ORDER BY total_rating DESC";

        $chatResult = mysqli_query($conn, $sql); 
        while($row=mysqli_fetch_assoc($chatResult)): ?>

            <!--Skriver ut alla chattar-->
            <details class="expand" id="chat<?=$row['id']?>">
                <summary class="title"><p class="RatingSystem"><a href="discuss.php?vote=up&id=<?=$row['id']?>">⬆️</a><?=$row['total_rating']?><a href="discuss.php?vote=down&id=<?=$row['id']?>">⬇️</a></p>&nbsp;&nbsp;<h1><?=$row['chatname']?></h1><div class="filler"></div><p><?=$row['MaPhy']?></p></summary>
                <p class="title"><?=$row['description']?></p>

                <!--Skriver ut meddelanden i chatten-->
                <?php
                $sql="SELECT * FROM messages WHERE chatid={$row['id']}";
                $resultMessage=mysqli_query($conn, $sql);
                while($rowMessage=mysqli_fetch_assoc($resultMessage)):?>
                    <?php 
                    $sql="SELECT username FROM users WHERE id={$rowMessage['userid']}"; //Hämtar username
                    $username=mysqli_query($conn, $sql);
                    $username=mysqli_fetch_assoc($username);
                    ?>
                    <p class="message"><?=$username['username']?>: <?=$rowMessage['message'];?></p> <!--Skriver username + meddelande-->
                <?php endwhile;?>
                
                <?php if(islevel(10)):?>
                <form action="discuss.php" method="post">
                    <input type="text" id="msg<?=$row['id']?>" name="msg" placeholder="Send message" required> <!--Meddelande-->
                    <input type="hidden" id="chatid" name="chatid" value="<?=$row['id']?>"> <!--Vilken chatt skcikas det i?-->
                    <button type="submit" name="sendmsg">Send</button>
                </form>
                <?php else:?>
                    <h2>You need to log in to post messages in discussions! </h2>
                <?php endif;?>
            </details>

        <?php endwhile;?>
    </main>

    <?php require_once("usefullThings/_footer.php")?>
</body>
</html>