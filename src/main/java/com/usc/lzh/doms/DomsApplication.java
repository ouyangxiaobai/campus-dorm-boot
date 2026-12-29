package com.usc.lzh.doms;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@MapperScan("com.usc.lzh.doms.mapper")
@SpringBootApplication
public class DomsApplication {

    public static void main(String[] args) {
        SpringApplication.run(DomsApplication.class, args);


//        TODO 启动打开默认浏览器访问（添加以下代码）
        try {
            Runtime.getRuntime().exec("cmd /c start http://localhost:8081/login.html");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

}
