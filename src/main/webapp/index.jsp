<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>HABITA - Panel de control</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/styles.css">
</head>
<body>

<nav class="barra-navegacion">
    <a class="marca-habita" href="<%= request.getContextPath() %>/">HABITA</a>
    <div class="enlaces-nav">
        <a href="<%= request.getContextPath() %>/">Inicio</a>
        <a href="<%= request.getContextPath() %>/habitaciones">Habitaciones</a>
        <a href="<%= request.getContextPath() %>/reservas">Reservas</a>
    </div>
</nav>

<header class="encabezado-principal">
    <h1>HABITA</h1>
    <p>Sistema de gestión y reservación de habitaciones</p>
</header>

<main class="contenedor inicio">

    <section class="presentacion-inicio">
        <span class="etiqueta-inicio">PANEL DE ADMINISTRACIÓN</span>
        <h2>Bienvenido a HABITA</h2>
        <p>
            Consulta el estado de tu hotel y administra
            las habitaciones y reservaciones desde un solo lugar.
        </p>
    </section>

    <section class="panel-indicadores">

        <article class="indicador">
            <span class="indicador-icono">01</span>
            <p>Habitaciones disponibles</p>
            <strong id="habitacionesDisponibles">...</strong>
        </article>

        <article class="indicador">
            <span class="indicador-icono">02</span>
            <p>Habitaciones ocupadas</p>
            <strong id="habitacionesOcupadas">...</strong>
        </article>

        <article class="indicador">
            <span class="indicador-icono">03</span>
            <p>Reservas registradas</p>
            <strong id="reservasRegistradas">...</strong>
        </article>

    </section>

    <p id="estadoPanel" class="estado-panel">
        Consultando información del hotel...
    </p>

    <section class="menu-inicio">

        <article class="opcion-inicio">
            <div class="icono-inicio">01</div>
            <h3>Gestión de habitaciones</h3>
            <p>
                Registra habitaciones, consulta sus características,
                revisa los precios y administra sus estados.
            </p>
            <a href="<%= request.getContextPath() %>/habitaciones">
                Consultar habitaciones →
            </a>
        </article>

        <article class="opcion-inicio">
            <div class="icono-inicio">02</div>
            <h3>Gestión de reservas</h3>
            <p>
                Consulta la disponibilidad, registra nuevas reservas
                y revisa la información de los huéspedes.
            </p>
            <a href="<%= request.getContextPath() %>/reservas">
                Administrar reservas →
            </a>
        </article>

    </section>

    <section class="mensaje-inicio">
        <h3>Todo tu hotel en un solo lugar</h3>
        <p>
            HABITA facilita la administración de habitaciones
            y reservaciones mediante una plataforma organizada.
        </p>
    </section>

</main>

<footer class="pie-pagina">
    <p>HABITA - Sistema de gestión hotelera</p>
    <p>Plataforma de administración y reservación de habitaciones</p>
</footer>

<script>
const contexto = "<%= request.getContextPath() %>";

function obtenerLista(datos) {
    if (Array.isArray(datos)) return datos;
    if (datos && Array.isArray(datos.value)) return datos.value;
    return [];
}

async function actualizarPanel() {
    const estado = document.getElementById("estadoPanel");

    try {
        const [respuestaHabitaciones, respuestaReservas] = await Promise.all([
            fetch(contexto + "/api/habitaciones"),
            fetch(contexto + "/api/reservas")
        ]);

        if (!respuestaHabitaciones.ok || !respuestaReservas.ok) {
            throw new Error("No fue posible consultar las API.");
        }

        const datosHabitaciones = obtenerLista(await respuestaHabitaciones.json());
        const datosReservas = obtenerLista(await respuestaReservas.json());

        const disponibles = datosHabitaciones.filter(h =>
            String(h.estado || "").trim().toLowerCase() === "disponible"
        ).length;

        const ocupadas = datosHabitaciones.filter(h =>
            String(h.estado || "").trim().toLowerCase() === "ocupada"
        ).length;

        document.getElementById("habitacionesDisponibles").textContent = disponibles;
        document.getElementById("habitacionesOcupadas").textContent = ocupadas;
        document.getElementById("reservasRegistradas").textContent = datosReservas.length;

        estado.textContent = "Información actualizada desde el sistema HABITA.";
    } catch (error) {
        estado.textContent = "No se pudo cargar la información. Verifica la conexión con el servidor.";
        console.error(error);
    }
}

actualizarPanel();
</script>

</body>
</html>
