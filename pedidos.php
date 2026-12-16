<?php
include "conexion.php";

if (!isset($_POST["resumen"])) {
    header("Location: pedidos.html");
    exit;
}

$nombre   = $_POST["nombre"];
$telefono = $_POST["telefono"];
$total    = $_POST["total"];
$resumen  = $_POST["resumen"];

$sql = "INSERT INTO mensaje_pedido (nombre, telefono, total, resumen) VALUES (?, ?, ?, ?)";
$consulta = mysqli_prepare($conexion, $sql);
mysqli_stmt_bind_param($consulta, "ssds", $nombre, $telefono, $total, $resumen);
mysqli_stmt_execute($consulta);

$numero = mysqli_insert_id($conexion);
?>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Pedido guardado - Emily's Factory</title>
  <link rel="stylesheet" href="pedidos.css">
</head>
<body>

  <header class="barra">
    <b>EMILY'S FACTORY</b>
    <nav>
      <a href="index.php">Inicio</a>
      <a href="catalogo.php">Catálogo</a>
      <a href="contacto.php">Contacto</a>
    </nav>
  </header>

  <main>
    <h2>¡Pedido guardado!</h2>
    <div class="caja">
      <h3>Pedido número <?php echo $numero; ?></h3>
      <p>Gracias, <?php echo htmlspecialchars($nombre); ?>. Mándale este número a Emily por mensaje directo (DM) para confirmar tu pedido y recibir los datos de pago.</p>
      <pre style="white-space:pre-wrap"><?php echo htmlspecialchars($resumen); ?></pre>
    </div>
  </main>

  <footer>Construyendo Aplicaciones Web 5E | CBTis 49</footer>
</body>
</html>