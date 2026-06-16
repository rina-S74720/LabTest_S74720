package com.lab.DAO;

import com.lab.bean.SessionBean;
import java.sql.*;
import java.util.*;

public class SessionDAO {

    private String jdbcURL = "jdbc:mysql://localhost:3306/drivesmart_db";

    private String jdbcUsername = "root";
    private String jdbcPassword = "";

    private static final String INSERT_SESSION
            = "INSERT INTO training_session (session_id,student_name,branch_location,lesson_type,status) "
            + "VALUES(?,?,?,?,?)";

    private static final String SELECT_ALL
            = "SELECT * FROM training_session";

    protected Connection getConnection() {

        Connection connection = null;

        try {

            Class.forName("com.mysql.jdbc.Driver");

            connection = DriverManager.getConnection(
                    jdbcURL,
                    jdbcUsername,
                    jdbcPassword);

        } catch (Exception e) {
            e.printStackTrace();
        }

        return connection;
    }

    public void insertSession(SessionBean session) {

        try (Connection connection = getConnection(); PreparedStatement statement
                = connection.prepareStatement(INSERT_SESSION)) {

            statement.setInt(1, session.getSession_id());
            statement.setString(2, session.getStudent_name());
            statement.setString(3, session.getBranch_location());
            statement.setString(4, session.getLesson_type());
            statement.setString(4, session.getStatus());

            statement.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<SessionBean> selectAllsession() {

        List<SessionBean> session = new ArrayList<>();

        try (Connection connection = getConnection(); PreparedStatement statement
                = connection.prepareStatement(SELECT_ALL)) {

            ResultSet rs = statement.executeQuery();

            while (rs.next()) {

                int session_id = rs.getInt("session_id");
                String student_name = rs.getString("student_name");
                String branch_location = rs.getString("branch_location");
                String lesson_type = rs.getString("lesson_type");
                String status = rs.getString("status");

                session.add(
                        new SessionBean(
                                session_id,
                                student_name,
                                branch_location,
                                lesson_type,
                                status));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return session;
    }
}
