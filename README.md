# Student Management System (Phase 1: Student CRUD)

Java Servlets + JSP + JDBC + MySQL, MVC with DAO layer.

## Setup
1. Install JDK 11+, Maven, MySQL 8, Tomcat 9.
2. Run `database/schema.sql` in MySQL Workbench.
3. Edit `src/main/java/com/sms/util/DBConnection.java` (user/password).
4. Build: `mvn clean package`
5. Copy `target/sms.war` into Tomcat's `webapps/` folder, start Tomcat.
6. Open http://localhost:8080/sms/

(IDE route: Import as Maven project in Eclipse/IntelliJ, add Tomcat 9, Run on Server.)

## Structure
- model/      Student.java        (data)
- dao/        StudentDAO.java     (SQL)
- controller/ StudentServlet.java (request handling)
- WEB-INF/views/*.jsp             (pages)

## Roadmap
Phase 2: login + sessions + BCrypt | Phase 3: courses & enrollment
Phase 4: attendance | Phase 5: marks & reports

## Easiest way to run (no Tomcat needed)
    mvn jetty:run
Then open http://localhost:8080/sms/   (stop with Ctrl+C)
