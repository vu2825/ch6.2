package com.example.survey;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Map;

@WebServlet(name = "SurveyServlet", urlPatterns = {"/survey"})
public class SurveyServlet extends HttpServlet {

    private static final Map<String, String> HEARD_MAP = Map.of(
            "search", "Search Engine",
            "word", "Word of Mouth",
            "other", "Other"
    );

    private static final Map<String, String> CONTACT_MAP = Map.of(
            "email", "Email",
            "postal", "Postal Mail",
            "both", "Both"
    );

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String firstName = n(request.getParameter("firstName"));
        String lastName  = n(request.getParameter("lastName"));
        String email     = n(request.getParameter("email"));

        String heard     = n(request.getParameter("heard"));
        String updates   = request.getParameter("updates");
        String contact   = n(request.getParameter("contact"));

        String heardLabel   = HEARD_MAP.getOrDefault(heard, "");
        String updatesLabel = (updates != null) ? "Yes" : "No";
        String contactLabel = CONTACT_MAP.getOrDefault(contact, "");

        request.setAttribute("firstName", firstName);
        request.setAttribute("lastName", lastName);
        request.setAttribute("email", email);
        request.setAttribute("heardLabel", heardLabel);
        request.setAttribute("updatesLabel", updatesLabel);
        request.setAttribute("contactLabel", contactLabel);

        request.getRequestDispatcher("/thanks.jsp").forward(request, response);
    }

    private String n(String s) { return s == null ? "" : s.trim(); }
}
