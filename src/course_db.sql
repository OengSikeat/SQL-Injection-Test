SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

CREATE TABLE `bookmark` (
                            `user_id` varchar(20) NOT NULL,
                            `playlist_id` varchar(20) NOT NULL,
                            PRIMARY KEY (`user_id`, `playlist_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `comments` (
                            `id` varchar(20) NOT NULL,
                            `content_id` varchar(20) NOT NULL,
                            `user_id` varchar(20) NOT NULL,
                            `tutor_id` varchar(20) NOT NULL,
                            `comment` varchar(1000) NOT NULL,
                            `date` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                            PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `contact` (
                           `id` INT AUTO_INCREMENT PRIMARY KEY,
                           `name` varchar(50) NOT NULL,
                           `email` varchar(50) NOT NULL,
                           `number` varchar(20) NOT NULL,
                           `message` varchar(1000) NOT NULL,
                           `date` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `content` (
                           `id` varchar(20) NOT NULL,
                           `tutor_id` varchar(20) NOT NULL,
                           `playlist_id` varchar(20) NOT NULL,
                           `title` varchar(100) NOT NULL,
                           `description` varchar(1000) NOT NULL,
                           `video` varchar(100) NOT NULL,
                           `thumb` varchar(100) NOT NULL,
                           `date` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                           `status` varchar(20) NOT NULL DEFAULT 'deactive',
                           PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `likes` (
                         `user_id` varchar(20) NOT NULL,
                         `tutor_id` varchar(20) NOT NULL,
                         `content_id` varchar(20) NOT NULL,
                         PRIMARY KEY (`user_id`, `content_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `playlist` (
                            `id` varchar(20) NOT NULL,
                            `tutor_id` varchar(20) NOT NULL,
                            `title` varchar(100) NOT NULL,
                            `description` varchar(1000) NOT NULL,
                            `thumb` varchar(100) NOT NULL,
                            `date` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                            `status` varchar(20) NOT NULL DEFAULT 'deactive',
                            PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `tutors` (
                          `id` varchar(20) NOT NULL,
                          `name` varchar(50) NOT NULL,
                          `profession` varchar(50) NOT NULL,
                          `email` varchar(50) NOT NULL UNIQUE,
                          `password` varchar(255) NOT NULL,
                          `image` varchar(100) NOT NULL,
                          PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `users` (
                         `id` varchar(20) NOT NULL,
                         `name` varchar(50) NOT NULL,
                         `email` varchar(50) NOT NULL UNIQUE,
                         `password` varchar(255) NOT NULL,
                         `image` varchar(100) NOT NULL,
                         PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

COMMIT;
