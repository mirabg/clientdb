create database clientDB;

use clientDB;

CREATE TABLE client_details (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(25) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(25) NOT NULL
);

CREATE TABLE client_meetings (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    topic VARCHAR(25) NOT NULL,
    number_of_people INT NOT NULL,
    meeting_date DATE NOT NULL,
    client_details_id BIGINT,
    FOREIGN KEY (client_details_id) REFERENCES client_details(id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

-- Insert sample data into client_details
INSERT INTO client_details (name, email, password)
VALUES
('Alice Johnson', 'alice.johnson@example.com', 'alice123'),
('Bob Smith', 'bob.smith@example.com', 'bobsecure'),
('Charlie Davis', 'charlie.davis@example.com', 'charliepwd'),
('Diana Prince', 'diana.prince@example.com', 'wonderwoman'),
('Ethan Brown', 'ethan.brown@example.com', 'ethanpass');

-- Insert sample data into client_meetings
INSERT INTO client_meetings (topic, number_of_people, meeting_date, client_details_id)
VALUES
('Project Kickoff', 5, '2025-01-15', 1),
('Budget Review', 3, '2025-02-10', 1),
('Product Demo', 8, '2025-03-05', 2),
('Team Sync', 6, '2025-04-20', 3),
('Strategy Planning', 10, '2025-05-18', 3),
('Client Feedback', 4, '2025-06-25', 4),
('Sales Update', 7, '2025-07-12', 5),
('Marketing Review', 9, '2025-08-02', 2),
('Hiring Discussion', 3, '2025-09-09', 4),
('Performance Check', 2, '2025-10-11', 5);


SELECT
    cd.id AS client_id,
    cd.name AS client_name,
    cd.email AS client_email,
    cm.id AS meeting_id,
    cm.topic AS meeting_topic,
    cm.number_of_people,
    cm.meeting_date
FROM
    client_details cd
LEFT JOIN
    client_meetings cm
ON
    cd.id = cm.client_details_id;