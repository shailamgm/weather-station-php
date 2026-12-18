![Development](https://img.shields.io/badge/PROJECT-In_Development-orange?style=for-the-badge)

# Weather Station - Arduino and PHP
Pure PHP web app to display data from an Arduino weather station.

## Technologies
- PHP
- HTML / CSS
- Docker
- XAMPP
- MySQL (v9.7)
- Arduino
- Git

## Features
- Display weather station coordinates.
- Consult the latest temperature, humidity, atmospheric pressure and wind speed readings.
- View daily and monthly weather statistics.
- Display weather information through a simple web interface.

## Project Structure
```text
weather-station-php/
│
├── docker-compose.yml
├── Dockerfile
├── README.md
│
├── database/
│   ├── schema.sql
│   └── datos_prueba.sql
│
├── public/
│   ├── index.php
│   └── assets/
│       └── css/
│           └── style.css
│
├── app/
│   ├── config/
│   │   └── database.php
│   │
│   ├── models/
│   │   └── weather.php
│   │
│   ├── controllers/
│   │   └── weatherController.php
│   │
│   ├── views/
│   │   ├── dashboard.php
│   │   └── components/
│   │       ├── header.php
│   │       ├── footer.php
│   │       ├── latest-data.php
│   │       └── statistics.php
│   │
│   └── services/
│       └── statisticsService.php
│
└── docs/
    └── manual.md
```

### Members
- Arnau Farreras
- Shaila Martínez
