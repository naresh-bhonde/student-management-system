package com.sms.controller;

import com.sms.dao.StudentDAO;
import com.sms.model.Student;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

/**
 * Controller = receives the browser request, calls the DAO, picks the JSP.
 *   GET  /students              -> list (with ?q=search)
 *   GET  /students?action=new   -> empty form
 *   GET  /students?action=edit&id=3
 *   GET  /students?action=delete&id=3
 *   POST /students              -> save (insert if id==0, else update)
 */
@WebServlet("/students")
public class StudentServlet extends HttpServlet {
    private final StudentDAO dao = new StudentDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "list";

        try {
            switch (action) {
                case "new":
                    req.setAttribute("student", new Student());
                    forward(req, resp, "student-form.jsp");
                    break;
                case "edit":
                    int editId = Integer.parseInt(req.getParameter("id"));
                    req.setAttribute("student", dao.getById(editId));
                    forward(req, resp, "student-form.jsp");
                    break;
                case "delete":
                    dao.delete(Integer.parseInt(req.getParameter("id")));
                    resp.sendRedirect("students?msg=Student+deleted");
                    break;
                default:
                    req.setAttribute("students", dao.search(req.getParameter("q")));
                    req.setAttribute("q", req.getParameter("q"));
                    forward(req, resp, "student-list.jsp");
            }
        } catch (SQLException | NumberFormatException e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        Student s = new Student();
        s.setId(parseInt(req.getParameter("id"), 0));
        s.setName(trim(req.getParameter("name")));
        s.setRollNo(trim(req.getParameter("rollNo")));
        s.setEmail(trim(req.getParameter("email")));
        s.setPhone(trim(req.getParameter("phone")));
        s.setDepartment(trim(req.getParameter("department")));
        s.setYear(parseInt(req.getParameter("year"), 0));

        // Server-side validation (never trust only the HTML form!)
        String error = validate(s);
        if (error != null) {
            req.setAttribute("error", error);
            req.setAttribute("student", s);
            forward(req, resp, "student-form.jsp");
            return;
        }

        try {
            if (s.getId() == 0) {
                dao.add(s);
                resp.sendRedirect("students?msg=Student+added");
            } else {
                dao.update(s);
                resp.sendRedirect("students?msg=Student+updated");
            }
        } catch (SQLException e) {
            // 1062 = duplicate entry (roll number already exists)
            if (e.getErrorCode() == 1062) {
                req.setAttribute("error", "Roll number already exists.");
                req.setAttribute("student", s);
                forward(req, resp, "student-form.jsp");
            } else {
                throw new ServletException(e);
            }
        }
    }

    private String validate(Student s) {
        if (s.getName().isEmpty()) return "Name is required.";
        if (s.getRollNo().isEmpty()) return "Roll number is required.";
        if (!s.getEmail().matches("^[\\w.+-]+@[\\w-]+\\.[\\w.]+$")) return "Enter a valid email.";
        if (!s.getPhone().isEmpty() && !s.getPhone().matches("\\d{10}")) return "Phone must be 10 digits.";
        if (s.getDepartment().isEmpty()) return "Department is required.";
        if (s.getYear() < 1 || s.getYear() > 4) return "Year must be between 1 and 4.";
        return null;
    }

    private void forward(HttpServletRequest req, HttpServletResponse resp, String view)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/" + view).forward(req, resp);
    }

    private String trim(String s) { return s == null ? "" : s.trim(); }

    private int parseInt(String s, int def) {
        try { return Integer.parseInt(s); } catch (Exception e) { return def; }
    }
}
