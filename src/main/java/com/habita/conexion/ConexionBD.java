package com.habita.conexion;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConexionBD {

    private static String env(String nombre, String porDefecto) {
        String valor = System.getenv(nombre);
        return (valor == null || valor.isBlank()) ? porDefecto : valor;
    }

    public static Connection conectar() throws SQLException {

        try {
            Class.forName("org.postgresql.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException(
                "No se encontro el controlador JDBC de PostgreSQL.", e
            );
        }

        String host = env("DB_HOST", "localhost");
        String puerto = env("DB_PORT", "5432");
        String baseDatos = env("DB_NAME", "habita_db");
        String ssl = env("DB_SSLMODE", "disable");

        String url = "jdbc:postgresql://" + host + ":" + puerto
                + "/" + baseDatos + "?sslmode=" + ssl;

        String usuario = System.getenv("HABITA_DB_USER");
        String clave = System.getenv("HABITA_DB_PASSWORD");

        if (usuario == null || clave == null) {
            throw new SQLException(
                "Faltan las variables HABITA_DB_USER y HABITA_DB_PASSWORD."
            );
        }

        return DriverManager.getConnection(url, usuario, clave);
    }
}