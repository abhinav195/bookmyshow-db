# 🎬 BookMyShow — Database Design

A relational database schema modelling the movie ticketing interface of BookMyShow.
For a selected **Theatre** and **Date**, it lists all running movies with their
show timings, language, format, and audio/video specifications.

---

## 📁 Project Structure

```
bookmyshow-db/
│
├── README.md                    ← Project documentation (this file)
├── schema.sql                   ← DDL: CREATE TABLE statements
├── sample_data.sql              ← DML: INSERT INTO statements
└── queries/
    └── p2_shows_by_date.sql     ← P2: Show listing query
```

---

## 🗄️ Schema Overview

### Entities & Relationships

```
theatres (1) ──< screens (M)
screens  (1) ──< shows   (M)
movies   (1) ──< shows   (M)
```

### Tables

| Table      | Description                                     | Rows (Sample) |
| ---------- | ----------------------------------------------- | ------------- |
| `theatres` | Cinema halls with name and location             | 3             |
| `screens`  | Auditoriums within a theatre                    | 9             |
| `movies`   | Film titles with certification and duration     | 3             |
| `shows`    | Scheduled screenings with timing, format, price | 9             |

### Entity Attributes

**`theatres`**
| Column | Type | Description |
|--------------|----------------|------------------------|
| theatre_id | INT (PK) | Auto-increment ID |
| name | VARCHAR(100) | Theatre name |
| address | VARCHAR(255) | Street address |
| city | VARCHAR(100) | City |

**`screens`**
| Column | Type | Description |
|--------------|----------------|------------------------------------|
| screen_id | INT (PK) | Auto-increment ID |
| theatre_id | INT (FK) | References `theatres.theatre_id` |
| screen_name | VARCHAR(50) | e.g. "Screen 1" |
| capacity | SMALLINT | Total seating capacity |

**`movies`**
| Column | Type | Description |
|---------------|-----------------------|-------------------------------------|
| movie_id | INT (PK) | Auto-increment ID |
| title | VARCHAR(150) | Movie title |
| certification | ENUM(U, UA, A, S) | Censor board certification |
| duration_mins | SMALLINT | Runtime in minutes |
| genre | VARCHAR(50) | Genre (e.g. Action/Drama) |

**`shows`**
| Column | Type | Description |
|--------------|----------------------------|------------------------------------|
| show_id | INT (PK) | Auto-increment ID |
| movie_id | INT (FK) | References `movies.movie_id` |
| screen_id | INT (FK) | References `screens.screen_id` |
| show_date | DATE | Date of the show |
| show_time | TIME | Start time of the show |
| language | VARCHAR(30) | e.g. Telugu, Hindi, English |
| format | ENUM(2D, 3D, IMAX, 4DX) | Projection format |
| audio_spec | VARCHAR(50) | e.g. Dolby 7.1, ATMOS |
| video_spec | VARCHAR(50) | e.g. HD, 4K |
| price | DECIMAL(6,2) | Ticket price in INR |

---

## ✅ Normalization

| Normal Form | How it is satisfied                                                                                                                                               |
| ----------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **1NF**     | All columns are atomic. No repeating groups. Each table has a single-column Primary Key.                                                                          |
| **2NF**     | All tables use single-column surrogate PKs — partial dependency is structurally impossible.                                                                       |
| **3NF**     | Movie details live only in `movies`; theatre details live only in `theatres`. No transitive dependencies exist inside any table.                                  |
| **BCNF**    | Every functional determinant in each table is a candidate key. The unique constraint `(screen_id, show_date, show_time)` on `shows` makes it a candidate key too. |

---

## 🚀 How to Run

### Prerequisites

- MySQL 8.0+ installed
- MySQL CLI or MySQL Workbench

### Steps

**1. Clone the repository**

```bash
git clone https://github.com/YOUR_USERNAME/bookmyshow-db.git
cd bookmyshow-db
```

**2. Create tables**

```bash
mysql -u root -p < schema.sql
```

**3. Insert sample data**

```bash
mysql -u root -p < sample_data.sql
```

**4. Run the P2 query**

```bash
mysql -u root -p < queries/p2_shows_by_date.sql
```

---

## 🔍 P2 — Show Listing Query

Lists all shows on a given date at a given theatre, including movie name,
certification, language, format, audio/video specs, and show timings.

```sql
SELECT
    t.name              AS theatre_name,
    sc.screen_name,
    m.title             AS movie_title,
    m.certification,
    sh.language,
    sh.format,
    sh.audio_spec,
    sh.video_spec,
    sh.show_time,
    sh.price
FROM       shows    sh
INNER JOIN movies   m   ON sh.movie_id   = m.movie_id
INNER JOIN screens  sc  ON sh.screen_id  = sc.screen_id
INNER JOIN theatres t   ON sc.theatre_id = t.theatre_id
WHERE  t.theatre_id = 1
  AND  sh.show_date = '2024-09-25'
ORDER BY m.title ASC, sh.show_time ASC;
```

### Sample Output

| theatre_name    | screen_name | movie_title              | certification | language | format | audio_spec | video_spec | show_time | price  |
| --------------- | ----------- | ------------------------ | ------------- | -------- | ------ | ---------- | ---------- | --------- | ------ |
| PVR: Orion Mall | Screen 3    | Avatar: The Way of Water | UA            | Hindi    | 2D     | Dolby 7.1  | HD         | 10:30:00  | 250.00 |
| PVR: Orion Mall | Screen 2    | Avatar: The Way of Water | UA            | English  | 3D     | ATMOS      | 4K         | 11:00:00  | 350.00 |
| PVR: Orion Mall | Screen 2    | Avatar: The Way of Water | UA            | English  | 3D     | ATMOS      | 4K         | 15:30:00  | 350.00 |
| PVR: Orion Mall | Screen 1    | Dasara                   | UA            | Telugu   | 2D     | Dolby 7.1  | HD         | 10:00:00  | 200.00 |
| PVR: Orion Mall | Screen 1    | Dasara                   | UA            | Telugu   | 2D     | Dolby 7.1  | HD         | 14:30:00  | 200.00 |
| PVR: Orion Mall | Screen 1    | Dasara                   | UA            | Telugu   | 2D     | Dolby 7.1  | HD         | 19:00:00  | 220.00 |

---

## 👤 Author

- **Name:** Abhinav Pathak
- **GitHub:** [@abhinav195](https://github.com/abhinav195)
  Assignment submission — March 2026
