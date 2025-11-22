<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Bike Showroom Registration</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Poppins', sans-serif;
    }

    body {
        height: 100vh;
        background: url('https://images.unsplash.com/photo-1518655048521-f130df041f66?auto=format&fit=crop&w=1920&q=80') 
            no-repeat center center/cover;
        display: flex;
        justify-content: center;
        align-items: center;
        position: relative;
    }

    /* Slight dark layer for readability */
    body::before {
        content: "";
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: rgba(0, 0, 0, 0.35);
        z-index: 0;
    }

    .container {
        position: relative;
        z-index: 1;
        background: rgba(255, 255, 255, 0.15);
        backdrop-filter: blur(12px);
        border: 1px solid rgba(255, 255, 255, 0.3);
        border-radius: 15px;
        padding: 40px 50px;
        width: 370px;
        text-align: center;
        color: #fff;
        box-shadow: 0 8px 25px rgba(0, 0, 0, 0.4);
        animation: fadeIn 1.2s ease;
    }

    h2 {
        margin-bottom: 25px;
        color: #fff;
        font-weight: 600;
        letter-spacing: 1px;
        text-shadow: 0 2px 5px rgba(0,0,0,0.4);
    }

    form {
        display: flex;
        flex-direction: column;
        gap: 18px;
    }

    input[type="text"] {
        width: 100%;
        padding: 12px;
        border-radius: 8px;
        border: none;
        font-size: 15px;
        background: rgba(255, 255, 255, 0.25);
        color: #fff;
        outline: none;
        transition: all 0.3s ease;
    }

    input[type="text"]::placeholder {
        color: #f0f0f0;
    }

    input[type="text"]:focus {
        background: rgba(255, 255, 255, 0.35);
        box-shadow: 0 0 10px rgba(255,255,255,0.5);
    }

    input[type="submit"] {
        background: linear-gradient(90deg, #ff3c00, #cc0000);
        color: white;
        font-size: 16px;
        padding: 12px;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        font-weight: 600;
        letter-spacing: 0.5px;
        transition: all 0.3s ease;
        text-transform: uppercase;
    }

    input[type="submit"]:hover {
        transform: scale(1.05);
        background: linear-gradient(90deg, #ff6600, #990000);
        box-shadow: 0 4px 15px rgba(255,0,0,0.4);
    }

    .note {
        margin-top: 15px;
        font-size: 13px;
        color: #eee;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>
</head>
<body>

    <div class="container">
        <h2>Bike Showroom Registration</h2>

        <form action="save" method="post">
            <input type="text" name="name" placeholder="Enter your name" required />
            <input type="text" name="email" placeholder="Enter your email" required />
            <input type="text" name="mobile" placeholder="Enter your mobile number" required />
            <input type="text" name="city" placeholder="Enter your city" required />
            <input type="text" name="state" placeholder="Enter your state" required />
            <input type="submit" value="Register Now" />
        </form>

        <p class="note">We’ll contact you soon with exciting offers!</p>
    </div>

</body>
</html>
