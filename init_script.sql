SET NAMES utf8;
SET CHARACTER SET utf8;
SET collation_connection = utf8_general_ci;

-- Users Table (already defined) remains unchanged.

-- Create activities table
CREATE TABLE IF NOT EXISTS `activities` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `title` VARCHAR(255) NOT NULL,
    `icon` VARCHAR(255),
    `content` TEXT,
    `start_time` DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    `end_time` DATETIME(6),
    `type` ENUM('NORMAL', 'SPECIAL') NOT NULL DEFAULT 'NORMAL',
    `ended` BOOLEAN NOT NULL DEFAULT FALSE,
    PRIMARY KEY (`id`)
);

-- Create activity_participants table for the many-to-many relationship
CREATE TABLE IF NOT EXISTS `activity_participants` (
    `activity_id` BIGINT NOT NULL,
    `user_id` BIGINT NOT NULL,
    PRIMARY KEY (`activity_id`, `user_id`),
    FOREIGN KEY (`activity_id`) REFERENCES `activities` (`id`) ON DELETE CASCADE,
    FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
);

-- Insert sample activities
INSERT INTO `activities` (`id`, `title`, `icon`, `content`, `start_time`, `end_time`, `type`, `ended`) VALUES
    (1, 'Activity 1', 'icon1.png', 'Sample Content 1', '2025-09-01 08:00:00', NULL, 'NORMAL', FALSE),
    (2, 'Activity 2', 'icon2.png', 'Sample Content 2', '2025-09-03 10:00:00', NULL, 'SPECIAL', FALSE);

-- Create comments table
CREATE TABLE IF NOT EXISTS `comments` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `content` TEXT NOT NULL,
    `created_at` DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    `author_id` BIGINT NOT NULL,
    `post_id` BIGINT NOT NULL,
    `parent_id` BIGINT,
    `pinned_at` DATETIME(6),
    `deleted_at` DATETIME(6),
    PRIMARY KEY (`id`),
    FOREIGN KEY (`author_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
    FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE,
    FOREIGN KEY (`parent_id`) REFERENCES `comments` (`id`) ON DELETE SET NULL
);

-- Insert sample comments
INSERT INTO `comments` (`id`, `content`, `created_at`, `author_id`, `post_id`, `parent_id`, `pinned_at`, `deleted_at`) VALUES
    (1, 'Sample Comment 1', '2025-09-01 08:30:00', 1, 1, NULL, NULL, NULL),
    (2, 'Sample Reply to Comment 1', '2025-09-01 09:00:00', 2, 1, 1, NULL, NULL);

-- Additional tables will follow a similar pattern.