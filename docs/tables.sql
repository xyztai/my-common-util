CREATE TABLE `t_define_bk` (
  `id` int NOT NULL AUTO_INCREMENT,
  `bk_code` varchar(200) DEFAULT NULL,
  `bk_name` varchar(2000) DEFAULT NULL,
  `bk_codes` longtext,
  `bk_str` longtext,
  PRIMARY KEY (`id`),
  UNIQUE KEY `t_e_b_d` (`bk_code`)
) ENGINE=InnoDB AUTO_INCREMENT=229 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='板块定义'

CREATE TABLE `t_etf` (
  `id` int NOT NULL AUTO_INCREMENT,
  `stockCode` varchar(200) DEFAULT NULL,
  `stockName` varchar(200) DEFAULT NULL,
  `stockType` int DEFAULT NULL,
  `fullStockCode` varchar(200) DEFAULT NULL,
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='指数列表'

CREATE TABLE `t_etf_boll` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` varchar(100) DEFAULT NULL,
  `stockCode` varchar(200) DEFAULT NULL,
  `last` double DEFAULT NULL,
  `mb_20` double DEFAULT NULL,
  `boll_up_20` double DEFAULT NULL,
  `boll_dn_20` double DEFAULT NULL,
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `t_e_b_d_s` (`date`,`stockCode`),
  KEY `t_e_b_d` (`date`)
) ENGINE=InnoDB AUTO_INCREMENT=176789 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='计算boll-etf'

CREATE TABLE `t_etf_cci` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` varchar(100) DEFAULT NULL,
  `stockCode` varchar(200) DEFAULT NULL,
  `cci5` double DEFAULT NULL,
  `cci10` double DEFAULT NULL,
  `cci14` double DEFAULT NULL,
  `cci20` double DEFAULT NULL,
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `t_e_c_d_s` (`date`,`stockCode`),
  KEY `t_e_c_d` (`date`)
) ENGINE=InnoDB AUTO_INCREMENT=59284 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='计算cci-etf'

CREATE TABLE `t_etf_ma` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` varchar(100) DEFAULT NULL,
  `stockCode` varchar(200) DEFAULT NULL,
  `last` double DEFAULT NULL,
  `ma5` double DEFAULT NULL,
  `ma10` double DEFAULT NULL,
  `ma20` double DEFAULT NULL,
  `ma30` double DEFAULT NULL,
  `ma60` double DEFAULT NULL,
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `t_e_n_e_m_d_f` (`date`,`stockCode`),
  KEY `t_e_n_e_m_d` (`date`),
  KEY `t_e_n_e_m_f` (`stockCode`)
) ENGINE=InnoDB AUTO_INCREMENT=57979 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='计算ma的值-etf'

CREATE TABLE `t_etf_raw` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` varchar(100) DEFAULT NULL,
  `stockCode` varchar(200) DEFAULT NULL,
  `open` double DEFAULT NULL,
  `last` double DEFAULT NULL,
  `high` double DEFAULT NULL,
  `low` double DEFAULT NULL,
  `volume` double DEFAULT NULL,
  `amount` double DEFAULT NULL,
  `exchangeRaw` double DEFAULT NULL,
  `infoRaw` varchar(200) DEFAULT NULL,
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `clac_expma_5` double DEFAULT NULL,
  `clac_expma_10` double DEFAULT NULL,
  `chg` double DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `t_e_n_e_d_s` (`date`,`stockCode`),
  KEY `t_e_n_e_d` (`date`)
) ENGINE=InnoDB AUTO_INCREMENT=56958 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='从东财获取etf的历史数据'

CREATE TABLE `t_history_qq` (
  `id` int NOT NULL AUTO_INCREMENT,
  `source` varchar(100) NOT NULL COMMENT '数据来源',
  `day` varchar(100) DEFAULT NULL,
  `stock_name` varchar(200) DEFAULT NULL,
  `code` varchar(200) DEFAULT NULL,
  `open` double DEFAULT NULL,
  `last` double DEFAULT NULL,
  `high` double DEFAULT NULL,
  `low` double DEFAULT NULL,
  `volume` double DEFAULT NULL,
  `amount` double DEFAULT NULL,
  `zheng_fu` double DEFAULT NULL,
  `exchangeRaw` double DEFAULT NULL,
  `ttm` double DEFAULT NULL,
  `pe` double DEFAULT NULL,
  `vr` double DEFAULT NULL COMMENT '量比',
  `chg` double DEFAULT NULL,
  `kline_time` varchar(100) DEFAULT NULL,
  `kline_str` varchar(1000) DEFAULT NULL,
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `t_k_d_r_t_k_c` (`kline_time`,`code`)
) ENGINE=InnoDB AUTO_INCREMENT=209065 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='获取的kline数据'

CREATE TABLE `t_history_sina` (
  `id` int NOT NULL AUTO_INCREMENT,
  `day` varchar(100) DEFAULT NULL,
  `code` varchar(200) DEFAULT NULL,
  `open` double DEFAULT NULL,
  `close` double DEFAULT NULL,
  `high` double DEFAULT NULL,
  `low` double DEFAULT NULL,
  `volume` double DEFAULT NULL,
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `chg` double DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `t_s_d_h_u` (`day`,`code`)
) ENGINE=InnoDB AUTO_INCREMENT=2533 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='从sohu获取历史数据'

CREATE TABLE `t_history_str` (
  `id` int NOT NULL AUTO_INCREMENT,
  `stockCode` varchar(200) DEFAULT NULL,
  `str` longtext,
  `stockName` varchar(200) DEFAULT NULL COMMENT '上证指数',
  `url` varchar(1000) DEFAULT NULL COMMENT '网络url',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=844 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='从东财获取全量的历史数据(从浏览器/postman截取）'

CREATE TABLE `t_index` (
  `id` int NOT NULL AUTO_INCREMENT,
  `stockCode` varchar(200) DEFAULT NULL,
  `stockName` varchar(200) DEFAULT NULL,
  `stockType` int DEFAULT NULL,
  `fullStockCode` varchar(200) DEFAULT NULL,
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='指数列表'

CREATE TABLE `t_index_raw` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` varchar(100) DEFAULT NULL,
  `stockCode` varchar(200) DEFAULT NULL,
  `open` double DEFAULT NULL,
  `last` double DEFAULT NULL,
  `high` double DEFAULT NULL,
  `low` double DEFAULT NULL,
  `volume` double DEFAULT NULL,
  `amount` double DEFAULT NULL,
  `exchangeRaw` double DEFAULT NULL,
  `infoRaw` varchar(200) DEFAULT NULL,
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `clac_expma_5` double DEFAULT NULL,
  `clac_expma_10` double DEFAULT NULL,
  `chg` double DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `t_e_n_i_d_s` (`date`,`stockCode`),
  KEY `t_e_n_i_d` (`date`)
) ENGINE=InnoDB AUTO_INCREMENT=29636 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='从东财获取index的历史数据'

CREATE TABLE `t_stock` (
  `id` int NOT NULL AUTO_INCREMENT,
  `stockCode` varchar(200) DEFAULT NULL,
  `stockName` varchar(200) DEFAULT NULL,
  `stockType` int DEFAULT NULL,
  `fullStockCode` varchar(200) DEFAULT NULL,
  `bkName` varchar(2000) DEFAULT NULL,
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `t_h_s` (`stockCode`),
  KEY `t_h_f` (`fullStockCode`)
) ENGINE=InnoDB AUTO_INCREMENT=802 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='沪深300列表-包含板块名称'

CREATE TABLE `t_stock_9_zhuan` (
  `id` int NOT NULL AUTO_INCREMENT,
  `_date` varchar(100) DEFAULT NULL,
  `_stockCode` varchar(200) DEFAULT NULL,
  `_direction` varchar(200) DEFAULT NULL,
  `_9_zhuan` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `t_e_n_9_z` (`_date`,`_stockCode`,`_direction`),
  KEY `t_e_n_d` (`_date`)
) ENGINE=InnoDB AUTO_INCREMENT=7231977 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='从东财获取的9转数据'


CREATE TABLE `t_stock_boll` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` varchar(100) DEFAULT NULL,
  `stockCode` varchar(200) DEFAULT NULL,
  `last` double DEFAULT NULL,
  `mb_20` double DEFAULT NULL,
  `boll_up_20` double DEFAULT NULL,
  `boll_dn_20` double DEFAULT NULL,
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `t_s_b_d_s` (`date`,`stockCode`),
  KEY `t_s_b_d` (`date`)
) ENGINE=InnoDB AUTO_INCREMENT=3959145 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='计算boll-stock'

CREATE TABLE `t_stock_cci` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` varchar(100) DEFAULT NULL,
  `stockCode` varchar(200) DEFAULT NULL,
  `cci5` double DEFAULT NULL,
  `cci10` double DEFAULT NULL,
  `cci14` double DEFAULT NULL,
  `cci20` double DEFAULT NULL,
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `t_s_c_d_s` (`date`,`stockCode`),
  KEY `t_s_c_d` (`date`)
) ENGINE=InnoDB AUTO_INCREMENT=1238406 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='计算cci-stock'

CREATE TABLE `t_stock_longtou` (
  `id` int NOT NULL AUTO_INCREMENT,
  `stockCode` varchar(200) DEFAULT NULL,
  `stockName` varchar(200) DEFAULT NULL,
  `stockType` int DEFAULT NULL COMMENT '1-沪；0-深',
  `fullStockCode` varchar(200) DEFAULT NULL,
  `bkName` varchar(2000) DEFAULT NULL,
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `ranking` int DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `t_l_t_s` (`stockCode`),
  KEY `t_l_t_f` (`fullStockCode`)
) ENGINE=InnoDB AUTO_INCREMENT=331 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='热门版本的龙头'

CREATE TABLE `t_stock_ma` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` varchar(100) DEFAULT NULL,
  `stockCode` varchar(200) DEFAULT NULL,
  `last` double DEFAULT NULL,
  `ma5` double DEFAULT NULL,
  `ma10` double DEFAULT NULL,
  `ma20` double DEFAULT NULL,
  `ma30` double DEFAULT NULL,
  `ma60` double DEFAULT NULL,
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `t_e_n_m_d_f` (`date`,`stockCode`),
  KEY `t_e_n_m_d` (`date`),
  KEY `t_e_n_m_f` (`stockCode`)
) ENGINE=InnoDB AUTO_INCREMENT=1238183 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='计算ma的值'

CREATE TABLE `t_stock_raw` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` varchar(100) DEFAULT NULL,
  `stockCode` varchar(200) DEFAULT NULL,
  `open` double DEFAULT NULL,
  `last` double DEFAULT NULL,
  `high` double DEFAULT NULL,
  `low` double DEFAULT NULL,
  `volume` double DEFAULT NULL,
  `amount` double DEFAULT NULL,
  `exchangeRaw` double DEFAULT NULL,
  `infoRaw` varchar(200) DEFAULT NULL,
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `clac_expma_5` double DEFAULT NULL,
  `clac_expma_10` double DEFAULT NULL,
  `chg` double DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `t_e_n_d_s` (`date`,`stockCode`),
  KEY `t_e_n_d` (`date`)
) ENGINE=InnoDB AUTO_INCREMENT=3382399 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='从东财获取的hs300的历史数据'

CREATE TABLE `t_stock_raw_weekly` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` varchar(100) DEFAULT NULL,
  `stockCode` varchar(200) DEFAULT NULL,
  `open` double DEFAULT NULL,
  `last` double DEFAULT NULL,
  `high` double DEFAULT NULL,
  `low` double DEFAULT NULL,
  `volume` double DEFAULT NULL,
  `amount` double DEFAULT NULL,
  `exchangeRaw` double DEFAULT NULL,
  `infoRaw` varchar(200) DEFAULT NULL,
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `chg` double DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `t_e_n_d_s` (`date`,`stockCode`),
  KEY `t_e_n_d` (`date`)
) ENGINE=InnoDB AUTO_INCREMENT=4912221 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='从东财获取的hs300的历史数据（每周）'

CREATE TABLE `t_stock_right` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` varchar(100) DEFAULT NULL,
  `stockCode` varchar(200) DEFAULT NULL,
  `stockName` varchar(200) DEFAULT NULL,
  `info` varchar(500) DEFAULT NULL,
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `t_e_n_r_d_s` (`date`,`stockCode`)
) ENGINE=InnoDB AUTO_INCREMENT=46029 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='保存右侧数据'

CREATE TABLE `t_strategy_result` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` varchar(100) NOT NULL,
  `abbrStockCode` varchar(200) NOT NULL,
  `strategy_type` varchar(200) NOT NULL,
  `attribute‌‌_1` varchar(200) DEFAULT NULL,
  `attribute‌‌_2` varchar(200) DEFAULT NULL,
  `attribute‌‌_3` varchar(200) DEFAULT NULL,
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `t_s_r_s` (`strategy_type`),
  KEY `t_s_r_d_a_s` (`date`,`abbrStockCode`,`strategy_type`)
) ENGINE=InnoDB AUTO_INCREMENT=817 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='策略-记录'



