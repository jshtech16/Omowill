/*
 Navicat Premium Data Transfer

 Source Server         : root
 Source Server Type    : MySQL
 Source Server Version : 100432 (10.4.32-MariaDB)
 Source Host           : localhost:3306
 Source Schema         : omowill

 Target Server Type    : MySQL
 Target Server Version : 100432 (10.4.32-MariaDB)
 File Encoding         : 65001

 Date: 24/08/2024 03:45:26
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for admin
-- ----------------------------
DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `access_date` timestamp NOT NULL DEFAULT current_timestamp,
  `email` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT 'admin@admin.com',
  `password` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT 'admin',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admin
-- ----------------------------
INSERT INTO `admin` VALUES (1, '2024-06-07 03:40:33', 'admin@admin.com', 'admin');

-- ----------------------------
-- Table structure for info
-- ----------------------------
DROP TABLE IF EXISTS `info`;
CREATE TABLE `info`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` date NOT NULL,
  `title` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `subTitle` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `content` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `kind` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `senderInfo` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of info
-- ----------------------------
INSERT INTO `info` VALUES (1, '2024-05-15', 'リカレント教育動画コンテンツに関するニーズアンケートにご協力ください【12/17（日）まで】', '当サイトからのお知らせ', '長岡技術科学大学では、今後「まなびスクエア」のオンライン学習用動画コンテンツを充実させ、企業等で働く方々のリカレント教育にもご活用いただきたいと考えております。つきましては、本学が地方都市の工学系大学としてどのような動画コンテンツを提供していくか、各企業様等のニーズをお聴きし、ご意見を動画コンテンツ企画の参考としたいため、本アンケートにご協力くださるようお願い申し上げます。', 'admin', 'admin@admin.com');
INSERT INTO `info` VALUES (2, '2024-05-14', '2023年度「まちなかキャンパス長岡」開講講座をお知らせします', 'イベント情報', '「まちなかキャンパス長岡」で開催の本学教員等による開講講座をお知らせします。', 'admin', 'admin@admin.com');
INSERT INTO `info` VALUES (3, '0000-00-00', '2022年度「長岡モノづくりアカデミー」が開催されます', 'イベント情報', '長岡モノづくりアカデミーは、モノづくりにおける技術者の養成と企業の人材基盤の強化を図るため、産学官の連携により、NICO（公益財団法人にいがた産業創造機構）が運営し開催している人材育成講座です。\n\nアカデミー内のいくつかのコースで、本学教員が講義を担当しております。対象者は新潟県内企業の技術者に限られておりますが、ご興味のある方は下記リンクよりお申込みください。', 'admin', 'admin@admin.com');

-- ----------------------------
-- Table structure for pay_data
-- ----------------------------
DROP TABLE IF EXISTS `pay_data`;
CREATE TABLE `pay_data`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `create_at` timestamp NOT NULL DEFAULT current_timestamp,
  `first_name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `last_name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `birth` timestamp NOT NULL DEFAULT current_timestamp,
  `address` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `email` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `relation_file` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `death_file` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `user_id` int NOT NULL,
  `pay_state` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 38 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pay_data
-- ----------------------------

-- ----------------------------
-- Table structure for update_data
-- ----------------------------
DROP TABLE IF EXISTS `update_data`;
CREATE TABLE `update_data`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `create_at` timestamp NOT NULL DEFAULT current_timestamp,
  `database_path` varchar(300) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `data_path` varchar(300) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 308 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of update_data
-- ----------------------------
INSERT INTO `update_data` VALUES (278, '2024-08-24 03:20:47', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');
INSERT INTO `update_data` VALUES (279, '2024-08-24 03:20:54', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');
INSERT INTO `update_data` VALUES (280, '2024-08-24 03:21:40', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');
INSERT INTO `update_data` VALUES (281, '2024-08-24 03:21:54', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');
INSERT INTO `update_data` VALUES (282, '2024-08-24 03:22:15', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');
INSERT INTO `update_data` VALUES (283, '2024-08-24 03:22:53', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');
INSERT INTO `update_data` VALUES (284, '2024-08-24 03:24:32', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');
INSERT INTO `update_data` VALUES (285, '2024-08-24 03:24:51', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');
INSERT INTO `update_data` VALUES (286, '2024-08-24 03:25:14', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');
INSERT INTO `update_data` VALUES (287, '2024-08-24 03:25:33', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');
INSERT INTO `update_data` VALUES (288, '2024-08-24 03:25:47', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');
INSERT INTO `update_data` VALUES (289, '2024-08-24 03:26:46', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');
INSERT INTO `update_data` VALUES (290, '2024-08-24 03:27:02', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');
INSERT INTO `update_data` VALUES (291, '2024-08-24 03:27:21', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');
INSERT INTO `update_data` VALUES (292, '2024-08-24 03:27:25', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');
INSERT INTO `update_data` VALUES (293, '2024-08-24 03:27:33', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');
INSERT INTO `update_data` VALUES (294, '2024-08-24 03:27:57', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');
INSERT INTO `update_data` VALUES (295, '2024-08-24 03:28:58', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');
INSERT INTO `update_data` VALUES (296, '2024-08-24 03:29:05', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');
INSERT INTO `update_data` VALUES (297, '2024-08-24 03:29:51', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');
INSERT INTO `update_data` VALUES (298, '2024-08-24 03:30:06', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');
INSERT INTO `update_data` VALUES (299, '2024-08-24 03:30:48', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');
INSERT INTO `update_data` VALUES (300, '2024-08-24 03:33:16', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');
INSERT INTO `update_data` VALUES (301, '2024-08-24 03:33:34', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');
INSERT INTO `update_data` VALUES (302, '2024-08-24 03:34:44', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');
INSERT INTO `update_data` VALUES (303, '2024-08-24 03:34:57', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');
INSERT INTO `update_data` VALUES (304, '2024-08-24 03:35:15', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');
INSERT INTO `update_data` VALUES (305, '2024-08-24 03:37:23', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');
INSERT INTO `update_data` VALUES (306, '2024-08-24 03:42:50', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');
INSERT INTO `update_data` VALUES (307, '2024-08-24 03:43:30', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\omowill_backup_2024-08-23.sql', 'C:\\Users\\Administrator\\Desktop\\omowill\\react-omowill\\public\\backups\\directories_backup_2024-08-23}.zip');

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `firstname` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `lastname` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `birthdate` date NOT NULL,
  `prefectures` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `address1` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `address2` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `postal_code` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `apartment` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `email` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `password` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `telephone` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `status` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (5, 'first name', 'last name', '2024-07-17', 'dd', 'addr', 'addr', '115600', 'dd', 'pacodev0312@gmail.com', 'aaa', '', 'user', '2024-07-17 09:01:41');
INSERT INTO `user` VALUES (6, 'first name', 'last name', '2024-07-17', 'dd', 'addr', 'addr', '115600', 'dd', 'pacodev@gmail.com', 'aaa', '', 'user', '2024-07-17 09:02:22');
INSERT INTO `user` VALUES (7, 'first name', 'last name', '2024-07-17', 'dd', 'addr', 'addr', '115600', 'dd', 'paco@gmail.com', 'aaa', '', 'user', '2024-07-17 09:02:36');

-- ----------------------------
-- Table structure for user_borns_pdf
-- ----------------------------
DROP TABLE IF EXISTS `user_borns_pdf`;
CREATE TABLE `user_borns_pdf`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `pdf_child0_status` tinyint(1) NOT NULL,
  `pdf_child0_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_child0_birth` date NOT NULL,
  `pdf_child0_url` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_child0_description` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_child0_update_date` timestamp NOT NULL DEFAULT current_timestamp,
  `pdf_child1_status` tinyint(1) NOT NULL,
  `pdf_child1_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_child1_birth` date NOT NULL,
  `pdf_child1_url` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_child1_description` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_child1_update_date` timestamp NOT NULL DEFAULT current_timestamp,
  `pdf_child2_status` tinyint(1) NOT NULL,
  `pdf_child2_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_child2_birth` date NOT NULL,
  `pdf_child2_url` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_child2_description` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_child2_update_date` timestamp NOT NULL DEFAULT current_timestamp,
  `pdf_child3_status` tinyint(1) NOT NULL,
  `pdf_child3_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_child3_birth` date NOT NULL,
  `pdf_child3_url` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_child3_description` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_child3_update_date` timestamp NOT NULL DEFAULT current_timestamp,
  `pdf_child4_status` tinyint(1) NOT NULL,
  `pdf_child4_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_child4_birth` date NOT NULL,
  `pdf_child4_url` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_child4_description` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_child4_update_date` timestamp NOT NULL DEFAULT current_timestamp,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `user_id`(`user_id` ASC) USING BTREE,
  CONSTRAINT `user_borns_pdf_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_borns_pdf
-- ----------------------------
INSERT INTO `user_borns_pdf` VALUES (5, 5, 0, '', '0000-00-00', '', '', '2024-07-17 09:01:41', 0, '', '0000-00-00', '', '', '2024-07-17 09:01:41', 0, '', '0000-00-00', '', '', '2024-07-17 09:01:41', 0, '', '0000-00-00', '', '', '2024-07-17 09:01:41', 0, '', '0000-00-00', '', '', '2024-07-17 09:01:41');
INSERT INTO `user_borns_pdf` VALUES (6, 6, 0, '', '0000-00-00', '', '', '2024-07-17 09:02:22', 0, '', '0000-00-00', '', '', '2024-07-17 09:02:22', 0, '', '0000-00-00', '', '', '2024-07-17 09:02:22', 0, '', '0000-00-00', '', '', '2024-07-17 09:02:22', 0, '', '0000-00-00', '', '', '2024-07-17 09:02:22');
INSERT INTO `user_borns_pdf` VALUES (7, 7, 0, '', '0000-00-00', '', '', '2024-07-17 09:02:36', 0, '', '0000-00-00', '', '', '2024-07-17 09:02:36', 0, '', '0000-00-00', '', '', '2024-07-17 09:02:36', 0, '', '0000-00-00', '', '', '2024-07-17 09:02:36', 0, '', '0000-00-00', '', '', '2024-07-17 09:02:36');

-- ----------------------------
-- Table structure for user_borns_video
-- ----------------------------
DROP TABLE IF EXISTS `user_borns_video`;
CREATE TABLE `user_borns_video`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `video_child0_status` tinyint(1) NOT NULL,
  `video_child0_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_child0_birth` date NOT NULL,
  `video_child0_url` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_child0_description` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_child0_update_date` timestamp NOT NULL DEFAULT current_timestamp,
  `video_child1_status` tinyint(1) NOT NULL,
  `video_child1_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_child1_birth` date NOT NULL,
  `video_child1_url` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_child1_description` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_child1_update_date` timestamp NOT NULL DEFAULT current_timestamp,
  `video_child2_status` tinyint(1) NOT NULL,
  `video_child2_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_child2_birth` date NOT NULL,
  `video_child2_url` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_child2_description` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_child2_update_date` timestamp NOT NULL DEFAULT current_timestamp,
  `video_child3_status` tinyint(1) NOT NULL,
  `video_child3_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_child3_birth` date NOT NULL,
  `video_child3_url` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_child3_description` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_child3_update_date` timestamp NOT NULL DEFAULT current_timestamp,
  `video_child4_status` tinyint(1) NOT NULL,
  `video_child4_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_child4_birth` date NOT NULL,
  `video_child4_url` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_child4_description` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_child4_update_date` timestamp NOT NULL DEFAULT current_timestamp,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `user_id`(`user_id` ASC) USING BTREE,
  CONSTRAINT `user_borns_video_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_borns_video
-- ----------------------------
INSERT INTO `user_borns_video` VALUES (5, 5, 0, '', '0000-00-00', '', '', '2024-07-17 09:01:41', 0, '', '0000-00-00', '', '', '2024-07-17 09:01:41', 0, '', '0000-00-00', '', '', '2024-07-17 09:01:41', 0, '', '0000-00-00', '', '', '2024-07-17 09:01:41', 0, '', '0000-00-00', '', '', '2024-07-17 09:01:41');
INSERT INTO `user_borns_video` VALUES (6, 6, 0, '', '0000-00-00', '', '', '2024-07-17 09:02:22', 0, '', '0000-00-00', '', '', '2024-07-17 09:02:22', 0, '', '0000-00-00', '', '', '2024-07-17 09:02:22', 0, '', '0000-00-00', '', '', '2024-07-17 09:02:22', 0, '', '0000-00-00', '', '', '2024-07-17 09:02:22');
INSERT INTO `user_borns_video` VALUES (7, 7, 0, '', '0000-00-00', '', '', '2024-07-17 09:02:36', 0, '', '0000-00-00', '', '', '2024-07-17 09:02:36', 0, '', '0000-00-00', '', '', '2024-07-17 09:02:36', 0, '', '0000-00-00', '', '', '2024-07-17 09:02:36', 0, '', '0000-00-00', '', '', '2024-07-17 09:02:36');

-- ----------------------------
-- Table structure for user_estate_pdf
-- ----------------------------
DROP TABLE IF EXISTS `user_estate_pdf`;
CREATE TABLE `user_estate_pdf`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `pdf_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `reg_num` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `location` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `prop_type` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `owner` varbinary(255) NULL DEFAULT NULL,
  `address` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `land_category` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `area` int NULL DEFAULT NULL,
  `acq_date` timestamp NULL DEFAULT NULL,
  `reg_right` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `prev_owner` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `boundary_detail` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `usage_right` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `other_right` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `restriction` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `shared_prop` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `own_ratio` int NULL DEFAULT NULL,
  `co_owner` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_estate_pdf
-- ----------------------------

-- ----------------------------
-- Table structure for user_make_will
-- ----------------------------
DROP TABLE IF EXISTS `user_make_will`;
CREATE TABLE `user_make_will`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `will_status` tinyint NOT NULL,
  `will_real_estate` varchar(300) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `will_real_url` varchar(300) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `will_real_description` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `will_update_date` timestamp NOT NULL DEFAULT current_timestamp,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `user_id`(`user_id` ASC) USING BTREE,
  CONSTRAINT `user_make_will_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_make_will
-- ----------------------------
INSERT INTO `user_make_will` VALUES (5, 5, 1, '/data/1724428324747.pdf', '\\data\\1724428333524.pdf', NULL, '2024-08-24 00:52:13');
INSERT INTO `user_make_will` VALUES (6, 6, 0, '', '', NULL, '2024-07-17 09:02:22');
INSERT INTO `user_make_will` VALUES (7, 7, 0, '', '', NULL, '2024-07-17 09:02:36');

-- ----------------------------
-- Table structure for user_will_pdf
-- ----------------------------
DROP TABLE IF EXISTS `user_will_pdf`;
CREATE TABLE `user_will_pdf`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `pdf_family_status` tinyint(1) NOT NULL,
  `pdf_family_lawyer_state` tinyint(1) NOT NULL,
  `pdf_family_lawyer_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_family_lawyer_relation` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_family_lawyer_birth` date NOT NULL,
  `pdf_family_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_family_url` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_family_description` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_family_update_date` timestamp NOT NULL DEFAULT current_timestamp,
  `pdf_relation_status` tinyint(1) NOT NULL,
  `pdf_relation_lawyer_state` tinyint(1) NOT NULL,
  `pdf_relation_lawyer_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_relation_lawyer_relation` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_relation_lawyer_birth` date NOT NULL,
  `pdf_relation_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_relation_url` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_relation_description` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_relation_update_date` timestamp NOT NULL DEFAULT current_timestamp,
  `pdf_other_status` tinyint(1) NOT NULL,
  `pdf_other_lawyer_state` tinyint(1) NOT NULL,
  `pdf_other_lawyer_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_other_lawyer_relation` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_other_lawyer_birth` date NOT NULL,
  `pdf_other_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_other_url` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_other_description` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pdf_other_update_date` timestamp NOT NULL DEFAULT current_timestamp,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `user_id`(`user_id` ASC) USING BTREE,
  CONSTRAINT `user_will_pdf_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_will_pdf
-- ----------------------------
INSERT INTO `user_will_pdf` VALUES (5, 5, 0, 0, '', '', '0000-00-00', '', '', '', '2024-07-17 09:01:41', 0, 0, '', '', '0000-00-00', '', '', '', '2024-07-17 09:01:41', 0, 0, '', '', '0000-00-00', '', '', '', '2024-07-17 09:01:41');
INSERT INTO `user_will_pdf` VALUES (6, 6, 0, 0, '', '', '0000-00-00', '', '', '', '2024-07-17 09:02:22', 0, 0, '', '', '0000-00-00', '', '', '', '2024-07-17 09:02:22', 0, 0, '', '', '0000-00-00', '', '', '', '2024-07-17 09:02:22');
INSERT INTO `user_will_pdf` VALUES (7, 7, 0, 0, '', '', '0000-00-00', '', '', '', '2024-07-17 09:02:36', 0, 0, '', '', '0000-00-00', '', '', '', '2024-07-17 09:02:36', 0, 0, '', '', '0000-00-00', '', '', '', '2024-07-17 09:02:36');

-- ----------------------------
-- Table structure for user_will_video
-- ----------------------------
DROP TABLE IF EXISTS `user_will_video`;
CREATE TABLE `user_will_video`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `video_family_status` tinyint(1) NOT NULL,
  `video_family_lawyer_state` tinyint(1) NOT NULL,
  `video_family_lawyer_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_family_lawyer_relation` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_family_lawyer_birth` date NOT NULL,
  `video_family_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_family_url` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_family_description` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_family_update_date` timestamp NOT NULL DEFAULT current_timestamp,
  `video_relation_status` tinyint(1) NOT NULL,
  `video_relation_lawyer_state` tinyint(1) NOT NULL,
  `video_relation_lawyer_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_relation_lawyer_relation` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_relation_lawyer_birth` date NOT NULL,
  `video_relation_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_relation_url` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_relation_description` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_relation_update_date` timestamp NOT NULL DEFAULT current_timestamp,
  `video_other_status` tinyint(1) NOT NULL,
  `video_other_lawyer_state` tinyint(1) NOT NULL,
  `video_other_lawyer_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_other_lawyer_relation` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_other_lawyer_birth` date NOT NULL,
  `video_other_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_other_url` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_other_description` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `video_other_update_date` timestamp NOT NULL DEFAULT current_timestamp,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `user_id`(`user_id` ASC) USING BTREE,
  CONSTRAINT `user_will_video_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_will_video
-- ----------------------------
INSERT INTO `user_will_video` VALUES (5, 5, 0, 0, '', '', '0000-00-00', '', '', '', '2024-07-17 09:01:41', 0, 0, '', '', '0000-00-00', '', '', '', '2024-07-17 09:01:41', 0, 0, '', '', '0000-00-00', '', '', '', '2024-07-17 09:01:41');
INSERT INTO `user_will_video` VALUES (6, 6, 0, 0, '', '', '0000-00-00', '', '', '', '2024-07-17 09:02:22', 0, 0, '', '', '0000-00-00', '', '', '', '2024-07-17 09:02:22', 0, 0, '', '', '0000-00-00', '', '', '', '2024-07-17 09:02:22');
INSERT INTO `user_will_video` VALUES (7, 7, 0, 0, '', '', '0000-00-00', '', '', '', '2024-07-17 09:02:36', 0, 0, '', '', '0000-00-00', '', '', '', '2024-07-17 09:02:36', 0, 0, '', '', '0000-00-00', '', '', '', '2024-07-17 09:02:36');

SET FOREIGN_KEY_CHECKS = 1;
