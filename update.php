<?php

$host = 'localhost'; 
$dbname = 'bookings'; 
$username = 'root';
$password = '';

try {
    $pdo = new PDO("mysql:host=$host;dbname=$dbname", $username, $password);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    $currentDate = date('Y-m-d');

    $updateRoomsToBooked = "
    UPDATE sharm
    SET 
        state = 'Booked', 
        check_in = :currentDate,
        check_out = (SELECT check_out FROM reservations WHERE room_id = sharm.room_id AND check_in = :currentDate LIMIT 1)
    WHERE room_id IN (
        SELECT room_id
        FROM reservations
        WHERE check_in = :currentDate
    )
";
$stmt = $pdo->prepare($updateRoomsToBooked);
$stmt->execute([':currentDate' => $currentDate]);

    $stmt = $pdo->prepare($updateRoomsToBooked);
    $stmt->execute([':currentDate' => $currentDate]);

    $updateRoomsToAvailable = "
        UPDATE sharm
        SET state = 'Available', check_in = NULL, check_out = NULL
        WHERE room_id IN (
            SELECT room_id
            FROM reservations
            WHERE check_out = :currentDate
        )
    ";
    $stmt = $pdo->prepare($updateRoomsToAvailable);
    $stmt->execute([':currentDate' => $currentDate]);

    

    $deleteExpiredReservations = "
        DELETE FROM reservations
        WHERE check_out = :currentDate
    ";
    $stmt = $pdo->prepare($deleteExpiredReservations);
    $stmt->execute([':currentDate' => $currentDate]);

$updateRoomsToBooked = "
UPDATE marsa_matrouh
SET 
    state = 'Booked', 
    check_in = :currentDate,
    check_out = (SELECT check_out FROM reservations WHERE room_id = marsa_matrouh.room_id AND check_in = :currentDate LIMIT 1)
WHERE room_id IN (
    SELECT room_id
    FROM reservations
    WHERE check_in = :currentDate
)
";
$stmt = $pdo->prepare($updateRoomsToBooked);
$stmt->execute([':currentDate' => $currentDate]);

$stmt = $pdo->prepare($updateRoomsToBooked);
$stmt->execute([':currentDate' => $currentDate]);

$updateRoomsToAvailable = "
    UPDATE marsa_matrouh
    SET state = 'Available', check_in = NULL, check_out = NULL
    WHERE room_id IN (
        SELECT room_id
        FROM reservations
        WHERE check_out = :currentDate
    )
";
$stmt = $pdo->prepare($updateRoomsToAvailable);
$stmt->execute([':currentDate' => $currentDate]);



$deleteExpiredReservations = "
    DELETE FROM reservations
    WHERE check_out = :currentDate
";
$stmt = $pdo->prepare($deleteExpiredReservations);
$stmt->execute([':currentDate' => $currentDate]);

$updateRoomsToBooked = "
UPDATE aswan
SET 
    state = 'Booked', 
    check_in = :currentDate,
    check_out = (SELECT check_out FROM reservations WHERE room_id = aswan.room_id AND check_in = :currentDate LIMIT 1)
WHERE room_id IN (
    SELECT room_id
    FROM reservations
    WHERE check_in = :currentDate
)
";
$stmt = $pdo->prepare($updateRoomsToBooked);
$stmt->execute([':currentDate' => $currentDate]);

$stmt = $pdo->prepare($updateRoomsToBooked);
$stmt->execute([':currentDate' => $currentDate]);

$updateRoomsToAvailable = "
    UPDATE aswan
    SET state = 'Available', check_in = NULL, check_out = NULL
    WHERE room_id IN (
        SELECT room_id
        FROM reservations
        WHERE check_out = :currentDate
    )
";
$stmt = $pdo->prepare($updateRoomsToAvailable);
$stmt->execute([':currentDate' => $currentDate]);
$deleteExpiredReservations = "
    DELETE FROM reservations
    WHERE check_out = :currentDate
";
$stmt = $pdo->prepare($deleteExpiredReservations);
$stmt->execute([':currentDate' => $currentDate]);

$updateRoomsToBooked = "
UPDATE el_luxor
SET 
    state = 'Booked', 
    check_in = :currentDate,
    check_out = (SELECT check_out FROM reservations WHERE room_id = el_luxor.room_id AND check_in = :currentDate LIMIT 1)
WHERE room_id IN (
    SELECT room_id
    FROM reservations
    WHERE check_in = :currentDate
)
";
$stmt = $pdo->prepare($updateRoomsToBooked);
$stmt->execute([':currentDate' => $currentDate]);

$stmt = $pdo->prepare($updateRoomsToBooked);
$stmt->execute([':currentDate' => $currentDate]);

$updateRoomsToAvailable = "
    UPDATE el_luxor
    SET state = 'Available', check_in = NULL, check_out = NULL
    WHERE room_id IN (
        SELECT room_id
        FROM reservations
        WHERE check_out = :currentDate
    )
";
$stmt = $pdo->prepare($updateRoomsToAvailable);
$stmt->execute([':currentDate' => $currentDate]);



$deleteExpiredReservations = "
    DELETE FROM reservations
    WHERE check_out = :currentDate
";
$stmt = $pdo->prepare($deleteExpiredReservations);
$stmt->execute([':currentDate' => $currentDate]);

$updateRoomsToBooked = "
UPDATE el_alamin
SET 
    state = 'Booked', 
    check_in = :currentDate,
    check_out = (SELECT check_out FROM reservations WHERE room_id = el_alamin.room_id AND check_in = :currentDate LIMIT 1)
WHERE room_id IN (
    SELECT room_id
    FROM reservations
    WHERE check_in = :currentDate
)
";
$stmt = $pdo->prepare($updateRoomsToBooked);
$stmt->execute([':currentDate' => $currentDate]);

$stmt = $pdo->prepare($updateRoomsToBooked);
$stmt->execute([':currentDate' => $currentDate]);

$updateRoomsToAvailable = "
    UPDATE el_alamin
    SET state = 'Available', check_in = NULL, check_out = NULL
    WHERE room_id IN (
        SELECT room_id
        FROM reservations
        WHERE check_out = :currentDate
    )
";
$stmt = $pdo->prepare($updateRoomsToAvailable);
$stmt->execute([':currentDate' => $currentDate]);



$deleteExpiredReservations = "
    DELETE FROM reservations
    WHERE check_out = :currentDate
";
$stmt = $pdo->prepare($deleteExpiredReservations);
$stmt->execute([':currentDate' => $currentDate]);

$updateRoomsToBooked = "
UPDATE cairo
SET 
    state = 'Booked', 
    check_in = :currentDate,
    check_out = (SELECT check_out FROM reservations WHERE room_id = cairo.room_id AND check_in = :currentDate LIMIT 1)
WHERE room_id IN (
    SELECT room_id
    FROM reservations
    WHERE check_in = :currentDate
)
";
$stmt = $pdo->prepare($updateRoomsToBooked);
$stmt->execute([':currentDate' => $currentDate]);

$stmt = $pdo->prepare($updateRoomsToBooked);
$stmt->execute([':currentDate' => $currentDate]);

$updateRoomsToAvailable = "
    UPDATE cairo
    SET state = 'Available', check_in = NULL, check_out = NULL
    WHERE room_id IN (
        SELECT room_id
        FROM reservations
        WHERE check_out = :currentDate
    )
";
$stmt = $pdo->prepare($updateRoomsToAvailable);
$stmt->execute([':currentDate' => $currentDate]);



$deleteExpiredReservations = "
    DELETE FROM reservations
    WHERE check_out = :currentDate
";
$stmt = $pdo->prepare($deleteExpiredReservations);
$stmt->execute([':currentDate' => $currentDate]);
$updateRoomsToBooked = "
UPDATE hurghada
SET 
    state = 'Booked', 
    check_in = :currentDate,
    check_out = (SELECT check_out FROM reservations WHERE room_id = hurghada.room_id AND check_in = :currentDate LIMIT 1)
WHERE room_id IN (
    SELECT room_id
    FROM reservations
    WHERE check_in = :currentDate
)
";
$stmt = $pdo->prepare($updateRoomsToBooked);
$stmt->execute([':currentDate' => $currentDate]);

$stmt = $pdo->prepare($updateRoomsToBooked);
$stmt->execute([':currentDate' => $currentDate]);

$updateRoomsToAvailable = "
    UPDATE hurghada
    SET state = 'Available', check_in = NULL, check_out = NULL
    WHERE room_id IN (
        SELECT room_id
        FROM reservations
        WHERE check_out = :currentDate
    )
";
$stmt = $pdo->prepare($updateRoomsToAvailable);
$stmt->execute([':currentDate' => $currentDate]);



$deleteExpiredReservations = "
    DELETE FROM reservations
    WHERE check_out = :currentDate
";
$stmt = $pdo->prepare($deleteExpiredReservations);
$stmt->execute([':currentDate' => $currentDate]);

$updateRoomsToBooked = "
UPDATE el_giza
SET 
    state = 'Booked', 
    check_in = :currentDate,
    check_out = (SELECT check_out FROM reservations WHERE room_id = el_giza.room_id AND check_in = :currentDate LIMIT 1)
WHERE room_id IN (
    SELECT room_id
    FROM reservations
    WHERE check_in = :currentDate
)
";
$stmt = $pdo->prepare($updateRoomsToBooked);
$stmt->execute([':currentDate' => $currentDate]);

$stmt = $pdo->prepare($updateRoomsToBooked);
$stmt->execute([':currentDate' => $currentDate]);

$updateRoomsToAvailable = "
    UPDATE el_giza
    SET state = 'Available', check_in = NULL, check_out = NULL
    WHERE room_id IN (
        SELECT room_id
        FROM reservations
        WHERE check_out = :currentDate
    )
";
$stmt = $pdo->prepare($updateRoomsToAvailable);
$stmt->execute([':currentDate' => $currentDate]);



$deleteExpiredReservations = "
    DELETE FROM reservations
    WHERE check_out = :currentDate
";
$stmt = $pdo->prepare($deleteExpiredReservations);
$stmt->execute([':currentDate' => $currentDate]);

}catch (PDOException $e) {
        echo "فشل الاتصال بقاعدة البيانات: " . $e->getMessage();
        echo "الرمز: " . $e->getCode();
    }