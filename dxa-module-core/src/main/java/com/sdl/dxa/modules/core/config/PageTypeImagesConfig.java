package com.sdl.dxa.modules.core.config;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.sdl.webapp.common.api.WebRequestContext;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.PropertySource;
import org.springframework.core.io.ClassPathResource;
import org.springframework.stereotype.Component;

import javax.annotation.PostConstruct;
import java.io.IOException;
import java.util.Collections;
import java.util.List;
import java.util.Map;

/**
 * Equivalent of .NET PageTypeImagesConfigSection in Web.config.
 * Reads page type image mappings from page-type-images.json on the classpath.
 * Also exposes XPMLite configuration properties for use in JSPs.
 *
 * XPMLite properties are loaded from Tomcat's conf/dxa.properties file.
 * ${catalina.home} is resolved from the JVM system property that Tomcat sets automatically.
 */
@Component("pageTypeImagesConfig")
@PropertySource(
    value = "file:${catalina.home}/conf/dxa.properties",
    ignoreResourceNotFound = true
)
public class PageTypeImagesConfig {

    @Autowired
    private WebRequestContext webRequestContext;

    private List<Map<String, String>> images = Collections.emptyList();
    private String imagesJson = "[]";

    @Value("${client_id:}")
    private String clientId;

    @Value("${redirect_uri:}")
    private String redirectUri;

    @Value("${openapi_baseurl:}")
    private String openapiBaseurl;

    @Value("${authorization_baseurl:}")
    private String authorizationBaseurl;

    @Value("${contentServiceUrl:}")
    private String contentServiceUrl;

    @Value("${experience_space_url:}")
    private String experienceSpaceUrl;

    @PostConstruct
    public void init() {
        try {
            ObjectMapper mapper = new ObjectMapper();
            ClassPathResource resource = new ClassPathResource("page-type-images.json");
            images = mapper.readValue(resource.getInputStream(), new TypeReference<List<Map<String, String>>>() {});
            imagesJson = mapper.writeValueAsString(images);
        } catch (IOException e) {
            imagesJson = "[]";
        }
    }

    public List<Map<String, String>> getImages() {
        return images;
    }

    public String getImagesAsJson() {
        return imagesJson;
    }

    public String getClientId()             { return clientId; }
    public String getRedirectUri()          { return redirectUri; }
    public String getOpenapiBaseurl()       { return openapiBaseurl; }
    public String getAuthorizationBaseurl() { return authorizationBaseurl; }
    public String getContentServiceUrl()    { return contentServiceUrl; }
    public String getExperienceSpaceUrl()   { return experienceSpaceUrl; }
    public boolean isStaging()             { return webRequestContext.getLocalization().isStaging(); }
}
