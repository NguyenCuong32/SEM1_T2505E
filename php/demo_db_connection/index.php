<?php
    $username = $_POST['username'];
    $password = $_POST['password'];
    $userError = $passError = "";
    if ($_SERVER["REQUEST_METHOD"] == "POST") {
       if(empty($username))
       {
        $userError = "Username is required";
       }
        if(empty($password))
         {
          $passError = "Password is required";
         }
         else {
            login($username, $password);
         }
    }
    function login($username, $password_org) {
      $ip = '127.0.0.1';
      $port = 3306;
      $mysql_name = 'root';
      $mysql_pass = '';
      $db_name = 'demo_db';
      $query = "SELECT * FROM UserTbl WHERE Username='$username'";
    //   $options = [
    //     'cost' => 12,
    //     ];
    //   $password = password_hash($password_org, PASSWORD_BCRYPT, $options);
        $conn = new mysqli($ip, $mysql_name, $mysql_pass, $db_name, $port);
        if (!$conn) {
            echo "Connection failed: " . mysqli_connect_error();
            return false;
        }
        else {
            $result = mysqli_query($conn, $query);
            $hashed_password = "";
            if($result->num_rows > 0){
               $hashed_password = $result->fetch_assoc()['Password'];
                if(password_verify($password_org, $hashed_password)){
                echo "Login successful<br>";
                } else {
                echo "Login failed<br>";
            }
            }
        }
    }

?>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login</title>
</head>
<body>
    <form action="#" method="post">
        <label for="username">Username:</label>
        <input type="text" id="username" name="username"><br><br>
        <label for="password">Password:</label>
        <input type="password" id="password" name="password"><br><br>
        <input type="submit" value="Login">
    </form>
</body>
</html>