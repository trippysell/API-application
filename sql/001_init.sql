CREATE TABLE users (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    UNIQUE KEY users_email_unique (email)
);

CREATE TABLE applications (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED NOT NULL,
    company_name VARCHAR(255) NOT NULL,
    position VARCHAR(255) NOT NULL,
    job_url VARCHAR(2048),
    status VARCHAR(50) NOT NULL DEFAULT 'saved',
    applied_at DATE NULL,
    notes TEXT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT applications_status_check CHECK (status IN ('saved', 'applied', 'interview', 'offer', 'rejected', 'withdrawn')),

    CONSTRAINT applications_user_fk FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,

    KEY applications_user_id_index (user_id),
    KEY applications_user_status_index (user_id, status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;