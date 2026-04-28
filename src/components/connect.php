<?php
////$db_name = 'mysql:host=db;dbname=shop_db';
/*$db_name = 'mysql:host=mysql-service;dbname=shop_db';*/

//$user_name = 'myuser';
//$user_password = 'mypass';
//$conn = new PDO($db_name, $user_name, $user_password);

//$host = 'db';  
$host = 'db';          
$db   = 'shop_db';      
$user = 'myuser';      
$pass = 'mypass';      
$charset = 'utf8mb4';

$dsn = "mysql:host=$host;dbname=$db;charset=$charset";

$options = [
    PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,  // إظهار الأخطاء
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,        // طريقة جلب البيانات
    PDO::ATTR_EMULATE_PREPARES   => false,                   // تعطيل المحاكاة
];

try {
    $conn = new PDO($dsn, $user, $pass, $options);
    // echo "Database connected successfully!";
} catch (\PDOException $e) {
    throw new \PDOException($e->getMessage(), (int)$e->getCode());
}

?>
