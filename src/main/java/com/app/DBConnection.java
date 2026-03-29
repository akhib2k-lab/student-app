package com.app;

import java.sql.*;

public class DBConnection {
    // Use environment variable on Render, fallback to H2 locally
    private static final String URL      = System.getenv("DATABASE_URL") != null
            ? System.getenv("DATABASE_URL")
            : "jdbc:h2:~/studentdb;AUTO_SERVER=TRUE";
    private static final String USER     = System.getenv("DATABASE_URL") != null
            ? System.getenv("DB_USER") : "sa";
    private static final String PASSWORD = System.getenv("DATABASE_URL") != null
            ? System.getenv("DB_PASSWORD") : "";

    static {
        try (Connection conn = getConnection();
             Statement stmt = conn.createStatement()) {
            stmt.execute("""
                CREATE TABLE IF NOT EXISTS students (
                    id    INT AUTO_INCREMENT PRIMARY KEY,
                    name  VARCHAR(100) NOT NULL,
                    email VARCHAR(100) NOT NULL,
                    phone VARCHAR(20)
                )
            """);
            // Add phone column if upgrading from old schema
            try {
                stmt.execute("ALTER TABLE students ADD COLUMN IF NOT EXISTS phone VARCHAR(20)");
            } catch (Exception ignored) {}
        } catch (SQLException e) {
            throw new RuntimeException("Failed to initialize DB", e);
        }
    }

    public static Connection getConnection() throws SQLException {
        try {
            if (URL.startsWith("jdbc:postgresql")) {
                Class.forName("org.postgresql.Driver");
            } else {
                Class.forName("org.h2.Driver");
            }
        } catch (ClassNotFoundException e) {
            throw new SQLException("DB Driver not found", e);
        }
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
