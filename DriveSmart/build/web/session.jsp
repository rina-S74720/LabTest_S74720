<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
    <head>
        <title>Booking Session</title>

        <link rel="stylesheet"
              href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">

    </head>

    <body class="bg-light">

        <div class="container mt-5">

            <div class="row justify-content-center">

                <div class="col-md-6">

                    <div class="card shadow">

                        <div class="card-header bg-primary text-white">
                            <h3 class="text-center">
                                Add New Session
                            </h3>
                        </div>

                        <div class="card-body">

                            <form action="add" method="POST">

                                <div class="form-group">

                                    <label>Student Name</label>

                                    <input type="text"
                                           name="name"
                                           class="form-control"
                                           placeholder="Enter Name"
                                           required>

                                </div>

                                <div class="form-group">

                                    <label>Branch Location</label>

                                    <input type="text"
                                           name="location"
                                           class="form-control"
                                           placeholder="Enter Branch Location"
                                           required>

                                </div>

                                <div class="form-group">

                                    <label>Lesson Type</label>

                                    <input type="text"
                                           name="lesson"
                                           class="form-control"
                                           placeholder="Manual Car , Automatic Car , MotorCycle"
                                           required>

                                </div>

                                <div class="form-group">

                                    <label>Status</label>

                                    <input type="text"
                                           name="price"
                                           class="form-control"
                                           placeholder="Booked or Completed"
                                           required>

                                </div>

                                <div class="text-center">

                                    <input type="submit"
                                           value="Save"
                                           class="btn btn-success">

                                    <a href="list"
                                       class="btn btn-secondary">
                                        Back
                                    </a>

                                </div>

                            </form>

                        </div>

                    </div>

                </div>

            </div>

        </div>

    </body>
</html>