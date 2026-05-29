<!DOCTYPE html>
<?php
require_once("assets.php");

//Skapar ny chatt
if(isset($_POST['CreateBtn'])){
    $title=fix($_POST['header']);
    $description=fix($_POST['description']);
    $type=$_POST['MaPhy'];
    $user=$_SESSION['id'];
    $sql="INSERT INTO chat(userid,chatname,MaPhy,description) VALUES ('$user','$title','$type','$description')";
    $result=mysqli_query($conn, $sql);

    $sql="SELECT id FROM chat WHERE chatname = '$title' AND userid = '$user' "; //NÄSTA STEG, ENBART EN CHATT FÅR HA ETT CHATNAMN
    $result=mysqli_query($conn, $sql);
    echo "Antal svar:".mysqli_num_rows($result);
    if(mysqli_num_rows($result)==1){
        $row=mysqli_fetch_assoc($result);
        $chatid=$row['id'];
        header("Location: discuss.php#msg".$row['id']);
        exit();
    }
}

?>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <link rel="stylesheet" href="css/login.css">
    <script src="theme.js"></script>
</head>
<body>
    <div>
        <?php if(!islevel(10)):?>
            <p>You need an account to create disscussions!</p>
            <a href="login.php?ypxxs=a">Please Log in here!</a>
        <?php else:?>
            <form action="CreateDiscussion.php" method="post">
                <label for="header">Title</label>
                <input type="text" name="header" id="header" placeholdedr="Write the title here" required>
                <label for="background">Information</label>
                <input type="text" name="description" id="description" placeholder="Write the necessary information here" required>
                <select name="MaPhy" id="MaPhy" placeholder="Subject">
                    <option value="Maths" selected>Maths</option>
                    <option value="Physics">Physics</option>
                </select>
                <button type="submit" name="CreateBtn"> Create </button>
            </form>
        <?php endif;?>
        

    </div>
</body>
</html>