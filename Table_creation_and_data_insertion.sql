DROP TABLE IF EXISTS rsvps CASCADE;
DROP TABLE IF EXISTS events CASCADE;
DROP TABLE IF EXISTS users CASCADE;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE events (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    date DATE NOT NULL,
    city VARCHAR(100),
    created_by INT NOT NULL,
    CONSTRAINT fk_created_by FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE rsvps (
    id SERIAL PRIMARY KEY,
    user_id INT NOT NULL,
    event_id INT NOT NULL,
    status VARCHAR(10) CHECK (status IN ('Yes', 'No', 'Maybe')),
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_event FOREIGN KEY (event_id) REFERENCES events(id) ON DELETE CASCADE,
    UNIQUE (user_id, event_id)  
);

INSERT INTO users (name, email) VALUES
('Aansh Garg', 'aansh9325@gmail.com'),
('Ishita Verma', 'ishita.verma@gmail.com'),
('Rohan Mehta', 'rohan.mehta83@gmail.com'),
('Priya Nagar', 'priyanagar2351@gmail.com'),
('Kabir Singh', 'kabirsingh426@gmail.com'),
('Ananya Pandey', 'Pandeyananya@gmail.com'),
('Aditya Kumar', 'adityakumar0235235@gmail.com'),
('Kavya Singh', 'kavya325@gmail.com'),
('Manav Manocha', 'manavmanocha004@gmail.com'),
('Simran Kaur', 'simran.kaur@gmail.com');

INSERT INTO events (title, description, date, city, created_by) VALUES
('Tech Expo Bangalore 2025', 'Annual technology exhibition with startups and IT companies.', '2025-09-10', 'Bengaluru', 1),
('Delhi Startup Meetup', 'Pitching and networking session for entrepreneurs.', '2025-09-15', 'New Delhi', 2),
('AI & Data Science Workshop', 'Hands-on training on AI, ML, and Data Science tools.', '2025-09-20', 'Hyderabad', 3),
('Cultural Fest Mumbai', 'Music, dance, and theatre performances by artists.', '2025-09-25', 'Mumbai', 4),
('Chennai Community Connect', 'Networking and professional meetup for local techies.', '2025-09-30', 'Chennai', 5);

INSERT INTO rsvps (user_id, event_id, status) VALUES
(1, 1, 'Yes'),
(2, 1, 'Maybe'),
(3, 1, 'No'),
(4, 2, 'Yes'),
(5, 2, 'Yes'),
(6, 2, 'Maybe'),
(7, 3, 'Yes'),
(8, 3, 'Yes'),
(9, 3, 'Maybe'),
(10, 3, 'No'),
(1, 4, 'Yes'),
(2, 4, 'Yes'),
(3, 4, 'Maybe'),
(4, 4, 'No'),
(5, 5, 'Yes'),
(6, 5, 'Maybe'),
(7, 5, 'No'),
(8, 5, 'Yes'),
(9, 5, 'Yes'),
(10, 5, 'Maybe');
