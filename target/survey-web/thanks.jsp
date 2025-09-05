<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Thanks</title>
  <link rel="stylesheet" href="css/main.css">
</head>
<body>
<h1 class="teal">Thanks for taking our survey!</h1>
<p>Here is the information that you entered:</p>
<div class="kv">
  <div><strong>Email:</strong> <span>${email}</span></div>
  <div><strong>First Name:</strong> <span>${firstName}</span></div>
  <div><strong>Last Name:</strong> <span>${lastName}</span></div>
  <div><strong>Heard From:</strong> <span>${heardLabel}</span></div>
  <div><strong>Updates:</strong> <span>${updatesLabel}</span></div>
  <div><strong>Contact Via:</strong> <span>${contactLabel}</span></div>
</div>
</body>
</html>
