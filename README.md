# 高校宿舍管理系统

[99源码网 · 项目介绍](https://ym.maptoface.com/archives/55539) · [GitHub](https://github.com/ouyangxiaobai/campus-dorm-boot) · [Gitee](https://gitee.com/asdfasdasdfe/campus-dorm-boot)

学校可维护学生、教师和宿舍信息，通过列表和统计图查看住宿情况。DorMController 处理宿舍业务，StudentController、TeacherController 处理人员资料。

## 原项目运行截图

以下界面来自项目的运行记录，初始化空库后需另行准备本地测试数据。

### 校园登录页

![校园登录页](docs/1.png)

### 公告栏

![公告栏](docs/2.png)

### 宿舍统计

![宿舍统计](docs/3.png)

### 分类统计

![分类统计](docs/4.png)

## 初始化数据库

[SQL 脚本](schema.sql) 包含 12 张表的结构。请从仓库根目录启动 MySQL 客户端，使用独立的空库。

~~~sql
CREATE DATABASE doms CHARACTER SET utf8mb4;
USE doms;
SOURCE schema.sql;
~~~

## 部署应用

先修改 [application.properties](src/main/resources/application.properties) 中的 spring.datasource 配置。使用 JDK 8 和 Maven，在项目根目录运行 `mvn spring-boot:run`。 启动类为 com.usc.lzh.doms.DomsApplication，服务默认监听 8081。

请勿将本机数据库口令提交到仓库。

## 功能检查

录入虚构宿舍和两名测试学生，按宿舍查询记录，再核对统计图中的对应分类。演示时请勿上传真实学生名单。

## 许可与验证范围

自有代码采用 [MIT](LICENSE) 许可，第三方声明与许可保留。安装步骤根据源码和原目录整理，未完成部署测试。旧版框架仅建议在隔离的本地环境中使用。
