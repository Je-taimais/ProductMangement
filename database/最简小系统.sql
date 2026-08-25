/*
 Navicat Premium Dump SQL

 Source Server         : Mysqlfirst
 Source Server Type    : MySQL
 Source Server Version : 90200 (9.2.0)
 Source Host           : localhost:3306
 Source Schema         : 最简小系统

 Target Server Type    : MySQL
 Target Server Version : 90200 (9.2.0)
 File Encoding         : 65001

 Date: 26/08/2026 00:18:47
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for customers
-- ----------------------------
DROP TABLE IF EXISTS `customers`;
CREATE TABLE `customers`  (
  `id` int NOT NULL DEFAULT 0,
  `name` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `birthday` date NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of customers
-- ----------------------------
INSERT INTO `customers` VALUES (0, 'lizhongke', '1976-10-01');
INSERT INTO `customers` VALUES (1, 'zhangsan', '1997-12-09');
INSERT INTO `customers` VALUES (2, 'lisi', '1956-07-08');
INSERT INTO `customers` VALUES (3, 'wanger', '1999-01-08');
INSERT INTO `customers` VALUES (4, 'zhao', '1938-07-09');

-- ----------------------------
-- Table structure for products
-- ----------------------------
DROP TABLE IF EXISTS `products`;
CREATE TABLE `products`  (
  `id` int NOT NULL DEFAULT 0,
  `name` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `price` double(8, 0) NULL DEFAULT NULL,
  `num` int NULL DEFAULT NULL,
  `type` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of products
-- ----------------------------
INSERT INTO `products` VALUES (1, '小米10', 4400, 5, 2);
INSERT INTO `products` VALUES (2, '小米8', 3400, 10, 1);
INSERT INTO `products` VALUES (3, 'orange', 7, 300, 1);
INSERT INTO `products` VALUES (4, 'pineapple', 2, 100, 1);
INSERT INTO `products` VALUES (6, '小番茄', 8, 100, 1);

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `password` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (1, 'lzk', '123456');
INSERT INTO `users` VALUES (2, 'zhangsan', '123456');
INSERT INTO `users` VALUES (3, '', '');
INSERT INTO `users` VALUES (4, '', '');
INSERT INTO `users` VALUES (5, '', '');
INSERT INTO `users` VALUES (6, '', '');
INSERT INTO `users` VALUES (7, '', '');
INSERT INTO `users` VALUES (8, '小王', '123456');
INSERT INTO `users` VALUES (9, '', '');
INSERT INTO `users` VALUES (10, '', '');
INSERT INTO `users` VALUES (11, '', '');
INSERT INTO `users` VALUES (12, '', '');
INSERT INTO `users` VALUES (13, '', '');
INSERT INTO `users` VALUES (14, '', '');
INSERT INTO `users` VALUES (15, '', '');
INSERT INTO `users` VALUES (16, '', '');
INSERT INTO `users` VALUES (17, '', '');

SET FOREIGN_KEY_CHECKS = 1;
