<?php
session_start();


$conn = mysqli_connect("localhost", "root", "", "db_smartrent_motor");


if (!$conn) {
    die("Koneksi gagal: " . mysqli_connect_error());
}

$query = mysqli_query($conn, "SELECT * FROM motor");
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Smart Rent Motor</title>


    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>


<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="#">Smart Rent Motor</a>

        <div class="ms-auto">
            <?php if(isset($_SESSION['user'])): ?>
                <a href="#" class="btn btn-light btn-sm">Profile</a>
                <a href="#" class="btn btn-danger btn-sm">Logout</a>
            <?php else: ?>
                <a href="#" class="btn btn-light btn-sm">Login</a>
                <a href="#" class="btn btn-warning btn-sm">Register</a>
            <?php endif; ?>
        </div>
    </div>
</nav>

<div class="container text-center mt-5">
    <h1>Sistem Rental Motor</h1>
    <p class="text-muted">Pilih motor yang tersedia dan lakukan penyewaan</p>
</div>


<div class="container mt-4">
    <div class="row">

        <?php while($row = mysqli_fetch_assoc($query)): ?>
        <div class="col-md-3 mb-4">
            <div class="card">
                <div class="card-body">
                    <h5 class="card-title"><?php echo $row['nama_motor']; ?></h5>
                    <p>Plat: <?php echo $row['plat_nomor']; ?></p>
                    <p>Harga: Rp<?php echo number_format($row['harga_sewa']); ?></p>
                    <p>Status: <?php echo $row['status']; ?></p>

                    <a href="#" class="btn btn-primary btn-sm">Sewa</a>
                </div>
            </div>
        </div>
        <?php endwhile; ?>

    </div>
</div>

<footer class="bg-dark text-white text-center p-3 mt-5">
    <p><?php echo date('Y'); ?> Smart Rent Motor</p>
</footer>

</body>
</html>