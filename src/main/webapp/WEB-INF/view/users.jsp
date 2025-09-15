<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Users</title>
    <style>
        table {
            border-collapse: collapse;
            width: 60%;
        }
        th, td {
            border: 1px solid #333;
            padding: 8px;
            text-align: left;
        }
        form {
            display: inline;
        }
        .add-form {
            margin-top: 20px;
        }
        input[type="text"] {
            width: 150px;
        }
    </style>
</head>
<body>

<h2>Users</h2>

<table>
    <thead>
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Actions</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="user" items="${users}">
        <tr>
            <td>${user.id}</td>
            <td>${user.name}</td>
            <td>
                <form action="users/update" method="post">
                    <input type="hidden" name="id" value="${user.id}" />
                    <input type="text" name="name" placeholder="New name" />
                    <button type="submit">Update</button>
                </form>
                <form action="users/delete" method="post">
                    <input type="hidden" name="id" value="${user.id}" />
                    <button type="submit">Delete</button>
                </form>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>

<div class="add-form">
    <h3>Add User</h3>
    <form action="users/add" method="post">
        Name: <input type="text" name="name" required />
        <button type="submit">Add</button>
    </form>
</div>

</body>
</html>