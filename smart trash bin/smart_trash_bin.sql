
CREATE DATABASE smart_trash_bin;

USE smart_trash_bin;

CREATE TABLE sensor_logs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    timestamp DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    jarak_cm DECIMAL(5, 2) NOT NULL COMMENT 'Jarak sisa ke sampah dari sensor ultrasonik',
    kapasitas_persen INT NOT NULL COMMENT 'Tingkat kepenuhan sampah (0-100%)',
    nilai_gas INT NOT NULL COMMENT 'Pembacaan analog sensor Gas (0-1023)',
    pir_status BOOLEAN NOT NULL COMMENT 'Status deteksi PIR (0: Tidak, 1: Ada Gerakan)'
);

CREATE TABLE events_history (
    id INT AUTO_INCREMENT PRIMARY KEY,
    timestamp DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    event_type VARCHAR(50) NOT NULL COMMENT 'Contoh: FULL_DETECTED, SHREDDER_START, GAS_WARNING, NOTIF_SENT',
    message TEXT NOT NULL COMMENT 'Detail pesan atau notifikasi yang dikirim/terjadi'
);

CREATE TABLE config (
    setting_name VARCHAR(50) PRIMARY KEY COMMENT 'Nama setting, misal: FULL_THRESHOLD_CM',
    setting_value DECIMAL(10, 2) NOT NULL COMMENT 'Nilai pengaturan, misal: 10.0 atau 400',
    description VARCHAR(255)
);

INSERT INTO config (setting_name, setting_value, description) VALUES
('FULL_THRESHOLD_CM', 10.0, 'Jarak dari sensor (cm) untuk dianggap penuh. Dicacah jika <= nilai ini.'),
('GAS_DANGER_ADC', 400, 'Nilai ADC (0-1023) sensor gas untuk memicu buzzer.');