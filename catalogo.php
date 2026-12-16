<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Emily's Factory - Estilo y diseño personalizado | CBTis</title>
  <link rel="stylesheet" href="catalogo.css">
</head>
<body>

  <header class="barra">
    <b>EMILY'S FACTORY</b>
    <nav>
      <a href="index.php">Inicio</a>
      <a href="pedidos.html">Pedidos</a>
      <a href="contacto.php">Contacto</a>
    </nav>
  </header>

  <main>

    <section id="catalogo">
      <h2>Nuestras muñecas</h2>
      <p class="nota">Da clic en "Elegir" en la que sea de tu agrado para comenzar a personalizarla.</p>

       <section id="como">
      <h2>Instrucciones para pedir tu muñeca</h2>
      <ol>
        <li>Elige tu muñeca en el catálogo con el botón "Elegir".</li>
        <li>Personalízala y revisa que la cuenta esté bien.</li>
        <li>Toca "Comprar": tu pedido se copia solo.</li>
        <li>Pégalo en un mensaje directo (DM) y envíamelo.</li>
        <li>Te confirmo el pedido y te paso los datos de pago.</li>
        <li>Al confirmar el pago, hago tu muñeca y te aviso cuando la envíe.</li>
      </ol>
    </section>

      <div class="rejilla">

        <article class="tipo">
          <img src="clasica.jpeg" alt="Muñeca clásica">
          <h3>Muñeca clásica</h3>
          <p><b>Detalles:</b> Muñeca de plástico. Cabello lacio, medio largo, oscuro, ojos de plástico.</p>
          <p><b>Vestimenta Base:</b> Camisón blanco con encaje y un par de zapatos blancos básicos y una diadema con moño.</p>
          <div class="precio">$350 MXN</div>
          <a class="btn oscuro" href="pedidos.html?muneca=0">Elegir</a>
        </article>

        <article class="tipo">
          <img src="royal.jpeg" alt="Muñeca royal">
          <h3>Muñeca royal</h3>
          <p><b>Detalles:</b> Cuerpo de porcelana articulada. Cabello ondulado, largo, castaño, ojos de vidrio.</p>
          <p><b>Vestimenta Base:</b> Vestido largo beige con detalles dorados y zapatillas adornadas.</p>
          <p><b>Incluye 3 accesorios:</b> un collar, corona y una capa.</p>
          <div class="precio">$550 MXN</div>
          <a class="btn oscuro" href="pedidos.php?muneca=1">Elegir</a>
        </article>

        <article class="tipo">
          <img src="me.jpeg" alt="Muñeca Me">
          <h3>Muñeca "Me"</h3>
          <p><b>Detalles:</b> Muñeca de plástico con ojos de vidrio. Es exactamente igual a su dueño: solo se necesita una descripción exacta de la persona o enviar su foto por DM. Excelente para regalar.</p>
          <p><b>Vestimenta:</b>Dependiendo de la imagen proporcionada por el cliente.</p>
          <p><b>Incluye accesorios:</b>Favor de especificar en el apatado de personalización de pedido.</p>
          <div class="precio">$450 MXN</div>
          <a class="btn oscuro" href="pedidos.php?muneca=2">Elegir</a>
        </article>

        <article class="tipo">
          <img src="baby.jpeg" alt="Baby Doll">
          <h3>Baby Doll</h3>
          <p><b>Detalles:</b> Hecha a base de silicón y tela, luce como un bebé. Cabello corto, ojos de vidrio. Apta para personas de 5 años en adelante.</p>
          <p><b>Vestimenta Base:</b> Mameluco blanco o rosa.</p>
          <p><b>Incluye 1 accesorios:</b>un peluche de oso mini.</p>
          <div class="precio">$400 MXN</div>
          <a class="btn oscuro" href="pedidos.php?muneca=3">Elegir</a>
        </article>

      </div>
    </section>

  </main>

  <footer>Construyendo Aplicaciones Web 5E|FAC|CBTis 49</footer>

</body>
</html>