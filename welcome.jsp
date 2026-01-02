<%@ page language="java" %>
<%
    HttpSession session1 = request.getSession(false);
    if (session1 == null || session1.getAttribute("username") == null) {
        request.setAttribute("error", "Session expired. Please login again.");
        RequestDispatcher rd = request.getRequestDispatcher("Login.jsp");
        rd.forward(request, response);
        return;
    }

    String user = (String) session1.getAttribute("username");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Welcome</title>

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            height: 100vh;
            background: linear-gradient(135deg, #43cea2, #185a9d);
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .welcome-card {
            background: #ffffff;
            width: 400px;
            padding: 35px;
            border-radius: 14px;
            text-align: center;
            box-shadow: 0 18px 35px rgba(0, 0, 0, 0.25);
            animation: slideUp 0.8s ease;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(25px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .welcome-card h2 {
            color: #333;
            font-weight: 600;
            margin-bottom: 10px;
        }

        .welcome-card span {
            color: #185a9d;
            font-weight: 500;
        }

        .subtitle {
            color: #666;
            font-size: 14px;
            margin-bottom: 25px;
        }

        .logout-btn {
            padding: 10px 25px;
            background: linear-gradient(135deg, #ff512f, #dd2476);
            border: none;
            border-radius: 6px;
            color: #fff;
            font-size: 15px;
            cursor: pointer;
            transition: 0.3s;
        }

        .logout-btn:hover {
            opacity: 0.9;
            transform: translateY(-2px);
        }
    </style>
</head>

<body>

<div class="welcome-card">
    <h2>Welcome, <span><%= user %></span></h2>
    <p class="subtitle">You have successfully logged in</p>

    <form action="Logout" method="post">
        <button type="submit" class="logout-btn">Logout</button>
    </form>
</div>

</body>
</html>
