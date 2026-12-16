<?php
include "conexion.php";

$usuarioAdmin = "emily";
$claveAdmin   = "muñecas01";

$claveCifrada = password_hash($claveAdmin, PASSWORD_DEFAULT);


$sql = "INSERT INTO administrador (usuario, contrasena) VALUES (?, ?)";
$consulta = mysqli_prepare($conexion, $sql);
mysqli_stmt_bind_param($consulta, "ss", $usuarioAdmin, $claveCifrada);

if (mysqli_stmt_execute($consulta)) {
    echo "Listo, la dueña quedó registrada. Ahora BORRA este archivo.";
} else {
    echo "No se pudo: " . mysqli_error($conexion);
}
?>