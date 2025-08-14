<?php
include 'config.php';

$name = $_POST['name'];
$email = $_POST['email'];
$phone = $_POST['phone'];
$password = $_POST['password'];
$role = $_POST['role'];

$sql = "INSERT INTO users (name, email, phone, password, role) 
        VALUES ('$name', '$email', '$phone', '$password', '$role')";

if(mysqli_query($conn, $sql)){
  echo "Registration successful!";
} else {
  echo "Error: " . mysqli_error($conn);
}
?>
