DROP DATABASE IF EXISTS weather_station;
CREATE DATABASE weather_station CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE weather_station;

CREATE TABLE station (
    id        INT AUTO_INCREMENT PRIMARY KEY,
    name      VARCHAR(100)  NOT NULL,
    location  VARCHAR(150)  NOT NULL,
    utm_x     DECIMAL(10,2) NOT NULL,
    utm_y     DECIMAL(10,2) NOT NULL,
    utm_zone  TINYINT       NOT NULL,
    latitude  DECIMAL(9,6)  NOT NULL,
    longitude DECIMAL(9,6)  NOT NULL,
    altitude  INT           NOT NULL
);

CREATE TABLE reading (
    id             INT AUTO_INCREMENT PRIMARY KEY,
    station_id     INT          NOT NULL,
    recorded_at    DATETIME     NOT NULL,
    temperature    DECIMAL(5,2) NOT NULL,
    humidity       DECIMAL(5,2) NOT NULL,
    pressure       DECIMAL(6,2) NOT NULL,
    wind_speed     DECIMAL(5,2) NOT NULL,
    FOREIGN KEY (station_id) REFERENCES station(id),
    INDEX idx_station_date (station_id, recorded_at)
);