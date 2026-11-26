package br.datasafe.util;

import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;

public class Conexao {

    private static final String URL = "jdbc:sqlite:datasafe.Conexao";

    public static Connection abrir() throws SQLException {
        Connection conn = DriverManager.getConnection(URL);
        try (Statement st = conn.createStatement()) {
            st.execute("PRAGMA foreign_keys = ON");
        }
        return conn;
    }

    public static void criarEsquema() {
        try (Connection conn = abrir();
             InputStream in = Conexao.class.getResourceAsStream("/schema.sql")) {

            String sql = new String(in.readAllBytes(), StandardCharsets.UTF_8);
            for (String comando : sql.split(";")) {
                if (!comando.isBlank()) {
                    try (Statement st = conn.createStatement()) {
                        st.execute(comando);
                    }
                }
            }
        } catch (Exception e) {
            throw new RuntimeException("Erro ao criar o banco", e);
        }
    }
}