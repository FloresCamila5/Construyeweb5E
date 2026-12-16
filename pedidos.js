
function llenarMenu(id, lista){
  var menu = buscar(id);
  for (var i = 0; i < lista.length; i++){
    var op = document.createElement("option");
    op.value = i;
    var extra = lista[i][1];
    op.textContent = lista[i][0] + (extra > 0 ? " (+" + dinero(extra) + ")" : "");
    menu.appendChild(op);
  }
}

function eleccion(id, lista){
  return lista[parseInt(buscar(id).value, 10)];
}

for (var i = 0; i < MUNECAS.length; i++){
  var op = document.createElement("option");
  op.value = i;
  op.textContent = MUNECAS[i].nombre + " (" + dinero(MUNECAS[i].precio) + ")";
  buscar("tipo").appendChild(op);
}
llenarMenu("tamano", TAMANOS);
llenarMenu("pelo", PELOS);
llenarMenu("color", COLORES);
llenarMenu("ojos", OJOS);
llenarMenu("ropa", ROPAS);
llenarMenu("envio", ENVIOS);

for (var a = 0; a <= MAX_ACCESORIOS; a++){
  var o = document.createElement("option");
  o.value = a;
  o.textContent = a + (a === 1 ? " accesorio" : " accesorios");
  buscar("acc").appendChild(o);
}


var enlace = window.location.search.match(/muneca=(\d+)/);
if (enlace && parseInt(enlace[1], 10) < MUNECAS.length){
  buscar("tipo").value = enlace[1];
}



function calcular(){
  var muneca = MUNECAS[parseInt(buscar("tipo").value, 10)];
  var accesorios = parseInt(buscar("acc").value, 10);

  var renglones = [
    ["Muñeca: " + muneca.nombre,                        muneca.precio],
    ["Tamaño: " + eleccion("tamano", TAMANOS)[0],       eleccion("tamano", TAMANOS)[1]],
    ["Pelo: " + eleccion("pelo", PELOS)[0],             eleccion("pelo", PELOS)[1]],
    ["Color de pelo: " + eleccion("color", COLORES)[0], eleccion("color", COLORES)[1]],
    ["Ojos: " + eleccion("ojos", OJOS)[0],              eleccion("ojos", OJOS)[1]],
    ["Vestimenta: " + eleccion("ropa", ROPAS)[0],       eleccion("ropa", ROPAS)[1]],
    ["Accesorios: " + accesorios + " x " + dinero(COSTO_ACCESORIO), accesorios * COSTO_ACCESORIO]
  ];

  var subtotal = 0;
  var tablaHTML = "";
  var textoResumen = "";

  for (var i = 0; i < renglones.length; i++){
    subtotal = subtotal + renglones[i][1];
    tablaHTML += "<tr><td>" + renglones[i][0] + "</td><td>" + dinero(renglones[i][1]) + "</td></tr>";
    textoResumen += "- " + renglones[i][0] + ": " + dinero(renglones[i][1]) + "\n";
  }

  var envio = eleccion("envio", ENVIOS);
  var total = subtotal + envio[1];

  tablaHTML += "<tr><td><b>Subtotal muñeca</b></td><td><b>" + dinero(subtotal) + "</b></td></tr>";
  tablaHTML += "<tr><td>Envío: " + envio[0] + "</td><td>" + dinero(envio[1]) + "</td></tr>";
  tablaHTML += '<tr class="total"><td>Total a pagar</td><td>' + dinero(total) + "</td></tr>";
  buscar("tabla").innerHTML = tablaHTML;

  var nombre = buscar("nombre").value || "(sin nombre)";
  var telefono = buscar("telefono").value || "(sin teléfono)";

  buscar("resumen").value =
    "PEDIDO DE: " + nombre + "\n" +
    "Teléfono: " + telefono + "\n\n" +
    textoResumen +
    "Subtotal muñeca: " + dinero(subtotal) + "\n" +
    "Envío (" + envio[0] + "): " + dinero(envio[1]) + "\n" +
    "TOTAL: " + dinero(total);

  buscar("total").value = total;
  buscar("vista").src = muneca.imagen;
}

var ids = ["tipo","tamano","pelo","color","ojos","ropa","acc","envio"];
for (var j = 0; j < ids.length; j++){
  buscar(ids[j]).onchange = calcular;
}
buscar("nombre").oninput = calcular;
buscar("telefono").oninput = calcular;


calcular();