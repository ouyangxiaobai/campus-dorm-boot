package com.usc.lzh.doms;

import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

@Configuration
public class MyPicConfig implements WebMvcConfigurer {

    /**
     * 上传的图片在F盘下的file目录下，访问路径如：http://localhost:8080/file/d3cf0281-bb7f-40e0-ab77-406db95ccf2c.jpg
     * 其中file表示访问的前缀。"file:F:/file/"是文件真实的存储路径
     *
     * @param registry
     */
    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        registry.addResourceHandler("/upload/stayin/**").
                addResourceLocations("file:D:/file/upload/stayin/"); //windows系统配置本地图片上传路径
//        addResourceLocations("file:/Users/hanmeng/Desktop/upload/upload/stayin/");  // mac系统
    }
}