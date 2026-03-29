<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List, com.app.Student" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Manager</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', sans-serif; background: #f0f2f5; min-height: 100vh; }

        header {
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white; padding: 20px 40px;
            display: flex; align-items: center; gap: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.2);
        }
        header h1 { font-size: 1.6rem; font-weight: 600; }

        .container { max-width: 960px; margin: 40px auto; padding: 0 20px; }

        .card {
            background: white; border-radius: 12px;
            padding: 28px; box-shadow: 0 2px 12px rgba(0,0,0,0.08);
            margin-bottom: 28px;
        }
        .card h2 { font-size: 1.1rem; color: #444; margin-bottom: 18px; font-weight: 600; }

        .form-row { display: flex; gap: 12px; flex-wrap: wrap; }
        .form-row input {
            flex: 1; min-width: 150px; padding: 10px 14px;
            border: 1.5px solid #ddd; border-radius: 8px;
            font-size: 0.95rem; outline: none; transition: border-color 0.2s;
        }
        .form-row input:focus { border-color: #667eea; }

        .btn { padding: 10px 22px; border: none; border-radius: 8px; font-size: 0.95rem; cursor: pointer; transition: opacity 0.2s; white-space: nowrap; }
        .btn:hover { opacity: 0.85; }
        .btn-add    { background: linear-gradient(135deg, #667eea, #764ba2); color: white; }
        .btn-update { background: linear-gradient(135deg, #f093fb, #f5576c); color: white; }
        .btn-cancel { background: #f0f0f0; color: #555; }

        .edit-banner {
            background: #fffbeb; border: 1.5px solid #fcd34d;
            border-radius: 8px; padding: 10px 16px;
            margin-bottom: 14px; font-size: 0.9rem; color: #92400e;
        }

        .stats { display: flex; gap: 16px; margin-bottom: 28px; }
        .stat-box {
            background: white; border-radius: 12px; padding: 20px 28px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.08); flex: 1; text-align: center;
        }
        .stat-box .num { font-size: 2rem; font-weight: 700; color: #667eea; }
        .stat-box .label { font-size: 0.85rem; color: #888; margin-top: 4px; }

        .table-card {
            background: white; border-radius: 12px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.08); overflow: hidden;
        }
        .table-card h2 { padding: 20px 24px; font-size: 1.1rem; color: #444; border-bottom: 1px solid #f0f0f0; }

        table { width: 100%; border-collapse: collapse; }
        thead { background: #fafafa; }
        th { padding: 12px 20px; text-align: left; font-size: 0.8rem; text-transform: uppercase; letter-spacing: 0.05em; color: #888; font-weight: 600; }
        td { padding: 14px 20px; border-top: 1px solid #f0f0f0; font-size: 0.95rem; color: #333; }
        tr:hover td { background: #fafbff; }

        .badge { display: inline-block; background: #ede9fe; color: #7c3aed; border-radius: 20px; padding: 3px 12px; font-size: 0.8rem; font-weight: 500; }

        .actions { display: flex; gap: 8px; }
        .btn-edit   { padding: 6px 14px; background: #eff6ff; color: #2563eb; border: 1px solid #bfdbfe; border-radius: 6px; font-size: 0.85rem; cursor: pointer; text-decoration: none; }
        .btn-delete { padding: 6px 14px; background: #fff0f0; color: #e53e3e; border: 1px solid #fecaca; border-radius: 6px; font-size: 0.85rem; cursor: pointer; }
        .btn-edit:hover   { background: #dbeafe; }
        .btn-delete:hover { background: #fee2e2; }

        .empty { text-align: center; padding: 40px; color: #aaa; font-size: 0.95rem; }
    </style>
</head>
<body>

<header>
    <span>🎓</span>
    <h1>Student Manager</h1>
</header>

<div class="container">

<%
    List<Student> students = (List<Student>) request.getAttribute("students");
    Student editStudent    = (Student) request.getAttribute("editStudent");
    int count = (students != null) ? students.size() : 0;
%>

    <!-- Add / Edit Form -->
    <div class="card">
        <% if (editStudent != null) { %>
            <div class="edit-banner">✏️ Editing student: <strong><%= editStudent.getName() %></strong></div>
            <h2>Edit Student</h2>
            <form action="students" method="post">
                <input type="hidden" name="_method" value="PUT" />
                <input type="hidden" name="id" value="<%= editStudent.getId() %>" />
                <div class="form-row">
                    <input type="text"  name="name"  value="<%= editStudent.getName() %>"  placeholder="Full Name"     required />
                    <input type="email" name="email" value="<%= editStudent.getEmail() %>" placeholder="Email Address" required />
                    <input type="text"  name="phone" value="<%= editStudent.getPhone() != null ? editStudent.getPhone() : "" %>" placeholder="Phone Number" />
                    <button type="submit" class="btn btn-update">Update</button>
                    <a href="students" class="btn btn-cancel">Cancel</a>
                </div>
            </form>
        <% } else { %>
            <h2>Add New Student</h2>
            <form action="students" method="post">
                <div class="form-row">
                    <input type="text"  name="name"  placeholder="Full Name"     required />
                    <input type="email" name="email" placeholder="Email Address" required />
                    <input type="text"  name="phone" placeholder="Phone Number" />
                    <button type="submit" class="btn btn-add">+ Add Student</button>
                </div>
            </form>
        <% } %>
    </div>

    <!-- Stats -->
    <div class="stats">
        <div class="stat-box">
            <div class="num"><%= count %></div>
            <div class="label">Total Students</div>
        </div>
    </div>

    <!-- Table -->
    <div class="table-card">
        <h2>Student List</h2>
        <% if (count == 0) { %>
            <div class="empty">No students yet. Add one above.</div>
        <% } else { %>
        <table>
            <thead>
                <tr>
                    <th>#</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <% for (Student s : students) { %>
                <tr>
                    <td><span class="badge">#<%= s.getId() %></span></td>
                    <td><%= s.getName() %></td>
                    <td><%= s.getEmail() %></td>
                    <td><%= s.getPhone() != null ? s.getPhone() : "—" %></td>
                    <td>
                        <div class="actions">
                            <a href="students?edit=<%= s.getId() %>" class="btn-edit">Edit</a>
                            <form action="students" method="post" style="display:inline">
                                <input type="hidden" name="_method" value="DELETE" />
                                <input type="hidden" name="id" value="<%= s.getId() %>" />
                                <button type="submit" class="btn-delete"
                                    onclick="return confirm('Delete <%= s.getName() %>?')">Delete</button>
                            </form>
                        </div>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
        <% } %>
    </div>

</div>
</body>
</html>
