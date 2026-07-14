package com.sdl.dxa.modules.core.config;

import com.sdl.dxa.api.datamodel.Constants;
import com.sdl.webapp.common.util.InitializationUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.DefaultServletHandlerConfigurer;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

/**
 * Registers a Spring MVC resource handler so that xpmlite static assets
 * (CSS, JS, images) under /content/xpmlite/ are served from an external
 * folder configured in dxa.properties via xpmlite.resources.path.
 *
 * Example dxa.properties entry:
 *   xpmlite.resources.path=file:C:/tridion/xpmlite-assets/
 *
 * Falls back to serving from /content/xpmlite/ inside the WAR if the
 * property is not set.
 */
@Configuration
public class XpmLiteWebMvcConfig implements WebMvcConfigurer {

    private static final Logger LOG = LoggerFactory.getLogger(XpmLiteWebMvcConfig.class);

    @Value("${xpmlite.resources.path:/content/xpmlite/}")
    private String xpmliteResourcesPath;

    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        LOG.info("XPMLite static resources served from: {}", xpmliteResourcesPath);
        registry.addResourceHandler("/content/xpmlite/**")
                .addResourceLocations(xpmliteResourcesPath);
    }

    @Override
    public void configureDefaultServletHandling(DefaultServletHandlerConfigurer configurer) {
        configurer.enable();
    }
}
