CREATE TABLE `allocationinfo` (
  `brcode` varchar(50) DEFAULT '' COMMENT '宿舍编号',
  `stuid` varchar(20) NOT NULL DEFAULT '' COMMENT '学号',
  `bed` int(11) DEFAULT NULL COMMENT '床位号',
  `status` int(11) DEFAULT '0' COMMENT '1已选/0未选',
  PRIMARY KEY (`stuid`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

CREATE TABLE `backtoscinfo` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `delay` varchar(20) DEFAULT '' COMMENT '是否延迟返校',
  `reason` text COMMENT '延迟原因',
  `time` varchar(20) DEFAULT NULL COMMENT '计划返校时间',
  `way` varchar(20) DEFAULT NULL COMMENT '交通工具',
  `trainnum` varchar(30) DEFAULT NULL COMMENT '车次',
  `stuid` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=37 DEFAULT CHARSET=utf8;

CREATE TABLE `buildroominfo` (
  `brcode` varchar(50) NOT NULL DEFAULT '' COMMENT '宿舍编号，由园区，楼栋数，宿舍号组成',
  `brarea` varchar(20) DEFAULT '' COMMENT '园区',
  `brbid` varchar(10) DEFAULT '' COMMENT '楼栋数',
  `brrid` varchar(10) DEFAULT '' COMMENT '宿舍号',
  `volume` int(10) DEFAULT NULL COMMENT '宿舍容量',
  `sex` varchar(10) DEFAULT '' COMMENT '宿舍性质(男/女)',
  `free` int(10) DEFAULT NULL COMMENT '空余人数',
  `people` int(10) DEFAULT NULL COMMENT '入住人数',
  PRIMARY KEY (`brcode`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

CREATE TABLE `cleaninfo` (
  `id` int(20) NOT NULL AUTO_INCREMENT COMMENT '随机生成的id',
  `checker` varchar(50) DEFAULT '' COMMENT '检查人',
  `brcode` varchar(50) DEFAULT '' COMMENT '宿舍编号',
  `content` text COMMENT '内容',
  `grade` int(10) DEFAULT NULL COMMENT '打分',
  `time` varchar(30) DEFAULT '' COMMENT '检查时间',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=34 DEFAULT CHARSET=utf8;

CREATE TABLE `duser` (
  `uid` varchar(20) NOT NULL,
  `uname` varchar(50) DEFAULT NULL,
  `upwd` varchar(20) DEFAULT NULL,
  `dept` varchar(100) DEFAULT NULL,
  `grade` varchar(20) DEFAULT NULL,
  `brarea` varchar(20) DEFAULT NULL,
  `brbid` varchar(10) DEFAULT NULL,
  `utype` int(10) DEFAULT '1',
  PRIMARY KEY (`uid`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

CREATE TABLE `leaveinfo` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `stuid` varchar(20) DEFAULT '' COMMENT '学号',
  `got` int(11) DEFAULT '0' COMMENT '去向（0留校/1回家/2外出）',
  `dest` text COMMENT '目的地',
  `time` varchar(20) DEFAULT NULL COMMENT '回校时间',
  `ectel` varchar(20) DEFAULT NULL COMMENT '紧急联系人',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=69 DEFAULT CHARSET=utf8;

CREATE TABLE `menu` (
  `id` int(11) NOT NULL COMMENT '菜单的编号',
  `pid` int(11) DEFAULT NULL COMMENT '菜单的父级菜单',
  `title` varchar(100) DEFAULT '' COMMENT '菜单标题',
  `utype` int(10) DEFAULT '0' COMMENT '用户类型',
  `href` varchar(255) DEFAULT '' COMMENT '链接',
  `target` varchar(20) DEFAULT '' COMMENT '菜单链接的打开方式',
  `icon` varchar(50) DEFAULT '' COMMENT '菜单的icon',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

CREATE TABLE `messageboard` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT '' COMMENT '标题',
  `time` datetime DEFAULT NULL COMMENT '发布时间',
  `content` text COMMENT '内容',
  `announcer` varchar(50) DEFAULT '' COMMENT '发布人',
  `brcode` varchar(50) DEFAULT '' COMMENT '发布的对象(宿舍楼)',
  `type` int(10) DEFAULT NULL COMMENT '类型(公告/失物招领/普通信息)',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=20 DEFAULT CHARSET=utf8;

CREATE TABLE `repairinfo` (
  `id` int(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '报修单编号',
  `stuid` varchar(20) DEFAULT '' COMMENT '报修人学号',
  `stutel` varchar(20) DEFAULT '' COMMENT '报修人联系方式',
  `brcode` varchar(50) DEFAULT '' COMMENT '宿舍编号',
  `type` varchar(20) DEFAULT '' COMMENT '报修类型',
  `content` text COMMENT '报修描述',
  `status` varchar(20) DEFAULT '未处理' COMMENT '报修状态',
  `subtime` varchar(30) DEFAULT '' COMMENT '报修单提交时间',
  PRIMARY KEY (`id`),
  KEY `stu_rep_stuid` (`stuid`)
) ENGINE=MyISAM AUTO_INCREMENT=32 DEFAULT CHARSET=utf8;

CREATE TABLE `stayinfo` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `stuid` varchar(20) DEFAULT '' COMMENT '学号',
  `reason` text COMMENT '留校原因',
  `time` varchar(20) DEFAULT '' COMMENT '留校截止时间',
  `opinion` text COMMENT '家长意见（图片路径）',
  `approvetext` text COMMENT '是否批准的解释',
  `approvetype` int(11) DEFAULT NULL COMMENT '是否批准（0批准/1不批准）',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=35 DEFAULT CHARSET=utf8;

CREATE TABLE `studentinfo` (
  `stuid` varchar(20) NOT NULL COMMENT '学号',
  `stuname` varchar(50) DEFAULT '' COMMENT '姓名',
  `stusex` varchar(10) DEFAULT '' COMMENT '性别',
  `stucollege` varchar(100) DEFAULT '' COMMENT '学院',
  `studept` varchar(100) DEFAULT '' COMMENT '专业',
  `stugrade` varchar(20) DEFAULT NULL COMMENT '年级',
  `stuclass` varchar(50) DEFAULT '' COMMENT '班级',
  `stutel` varchar(20) DEFAULT '' COMMENT '手机号',
  `stuqq` varchar(20) DEFAULT '' COMMENT 'QQ号',
  `stuwx` varchar(20) DEFAULT '' COMMENT '微信号',
  `stututorname` varchar(50) DEFAULT '' COMMENT '监护人姓名',
  `stututortel` varchar(20) DEFAULT '' COMMENT '监护人电话',
  `stuaddress` text COMMENT '家庭住址',
  PRIMARY KEY (`stuid`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

CREATE TABLE `suser` (
  `uid` varchar(20) NOT NULL COMMENT '工号/学号',
  `uname` varchar(50) DEFAULT NULL,
  `upwd` varchar(20) DEFAULT '' COMMENT '密码',
  `utype` int(10) DEFAULT '0' COMMENT '类型（0学生/1教师/2宿管员）',
  PRIMARY KEY (`uid`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;