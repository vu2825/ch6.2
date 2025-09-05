<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Murach's Java Servlet and JSP</title>
  <link rel="stylesheet" href="css/main.css">
</head>
<body>
<h1 class="teal">Survey</h1>
<p>If you have a moment, we'd appreciate it if you would fill out this survey.</p>
<h2>Your information:</h2>
<form action="survey" method="post" class="form">
  <div class="row">
    <label>First Name</label>
    <input type="text" name="firstName" required>
  </div>
  <div class="row">
    <label>Last Name</label>
    <input type="text" name="lastName" required>
  </div>
  <div class="row">
    <label>Email</label>
    <input type="email" name="email" required>
  </div>
  <h2>How did you hear about us?</h2>
  <div class="row radios">
    <label><input type="radio" name="heard" value="search" required> Search engine</label>
    <label><input type="radio" name="heard" value="word"> Word of mouth</label>
    <label><input type="radio" name="heard" value="other"> Other</label>
  </div>
  <h2>Would you like to receive announcements about new CDs and special offers?</h2>
  <div class="row">
    <label class="checkbox">
      <input type="checkbox" name="updates"> YES, I'd like that.
    </label>
  </div>
  <div class="row">
    <label>Please contact me by:</label>
    <select name="contact" required>
      <option value="email">Email</option>
      <option value="postal">Postal mail</option>
      <option value="both" selected>Email or postal mail</option>
    </select>
  </div>
  <div class="actions">
    <button type="submit">Submit</button>
  </div>
</form>
</body>
</html>
