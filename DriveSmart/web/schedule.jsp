<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
    <head>
        <title>Car Shop Application</title>

        <link rel="stylesheet"
              href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">

    </head>

    <body class="bg-light">

        <header>

            <nav class="navbar navbar-expand-md navbar-dark bg-dark">

                <div class="container">

                    <a class="navbar-brand" href="#">
                        Booking Session Application
                    </a>

                </div>

            </nav>

        </header>

        <div class="container mt-5">

            <div class="card shadow">

                <div class="card-header bg-primary text-white">

                    <h3 class="text-center">
                        Booking List
                    </h3>

                </div>

                <div class="card-body">

                    <div class="mb-3">

                        <a href="new"
                           class="btn btn-success">

                            Add New Booking

                        </a>

                    </div>

                    <div class="table-responsive">

                        <table class="table table-bordered table-hover">

                            <thead class="thead-dark">

                                <tr>
                                    <th>ID</th>
                                    <th>Student Name</th>
                                    <th>Branch Location</th>
                                    <th>Lesson Type</th>
                                    <th>Status</th>
                                </tr>

                            </thead>

                            <tbody>

                                <c:forEach var="session"
                                           items="${list}">

                                    <tr>

                                        <td>${session.session_id}</td>
                                        <td>${session.student_name}</td>
                                        <td>${session.branch_location}</td>
                                        <td>${session.lesson_type}</td>
                                        <td>${session.status}</td>

                                    </tr>

                                </c:forEach>

                            </tbody>

                        </table>

                    </div>

                </div>

            </div>

        </div>

    </body>
</html>