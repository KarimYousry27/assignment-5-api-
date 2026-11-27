<?php
$conn = mysqli_connect("localhost", "root", "", "School System");
if (!$conn) {
    die("Connection failed: " . mysqli_connect_error());
}
$name = "Omar Hassan";
$email = "omar@gmail.com";
$salary = 6500.00;
$hire_date = "2026-11-26";
$sql = "INSERT INTO employees (name, email, salary, hire_date) 
        VALUES ('$name', '$email', '$salary', '$hire_date')";
if (mysqli_query($conn, $sql)) {
    echo "Employee inserted successfully";
} else {
    echo "Error: " . mysqli_error($conn);
}
mysqli_close($conn);
?>