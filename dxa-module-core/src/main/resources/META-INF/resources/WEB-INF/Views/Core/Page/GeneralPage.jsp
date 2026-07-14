<!DOCTYPE html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="dxa" uri="http://www.sdl.com/tridion-dxa" %>
<%@ taglib prefix="xpm" uri="http://www.sdl.com/tridion-xpm" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<jsp:useBean id="pageModel" type="com.sdl.webapp.common.api.model.PageModel" scope="request"/>
<jsp:useBean id="markup" type="com.sdl.webapp.common.markup.Markup" scope="request"/>
<!--[if lt IE 7]><html class="no-js lt-ie9 lt-ie8 lt-ie7"><![endif]-->
<!--[if IE 7]><html class="no-js lt-ie9 lt-ie8"><![endif]-->
<!--[if IE 8]><html class="no-js lt-ie9"><![endif]-->
<!--[if gt IE 8]><!--><html class="no-js"><!--<![endif]-->

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>${pageModel.title}</title>
    <c:forEach var="meta" items="${pageModel.meta.entrySet()}">
        <meta name="${meta.key}" content="${meta.value}">
    </c:forEach>
    <link rel="stylesheet" href="${markup.versionedContent('/assets/css/main.css')}" type="text/css"/>
    <dxa:pluggableMarkup label="css"/>
    <!-- XPMLITE -->
    <link rel="stylesheet" href="/content/xpmlite/css/xpmlite.css">
    <link rel="stylesheet" href="/content/xpmlite/css/dxa-xpmlite-CM192OVL.css">
    <!-- XPMLITE END -->
    <script src="${markup.versionedContent('/assets/scripts/header.js')}"></script>
    <dxa:pluggableMarkup label="top-js"/>
    <!-- HTML5 Shim and Respond.js IE8 support of HTML5 elements and media queries -->
    <!--[if lt IE 9]>
    <script src="${markup.versionedContent('/assets/scripts/ie.js')}"></script>
    <![endif]-->
</head>
<body>
<dxa:region name="Header"/>
<main class="page-row page-row-expanded ${pageModel.htmlClasses}" role="main">
    <div class="container-fluid page-border">
        <dxa:region name="Hero"/>
        <dxa:region name="Content Tools"/>
        <div class="row">
            <c:set var="hasLeftBar"
                   value="${pageModel.containsRegion('Left Navigation') || pageModel.containsRegion('Left')}"/>
            <c:set var="mainContainerSize" value="${hasLeftBar ? 9 : 12}"/>
            <c:if test="${hasLeftBar}">
                <div class="col-sm-12 col-md-3">
                    <dxa:region name="Left Navigation" containerSize="3"/>
                    <dxa:region name="Left" containerSize="3"/>
                </div>
            </c:if>
            <div class="col-sm-12 col-md-${mainContainerSize}">
                <dxa:regions exclude="Hero,Left,Left Navigation,Header,Footer,Content Tools"
                             containerSize="${mainContainerSize}"/>
            </div>
        </div>
    </div>
</main>
<dxa:region name="Footer"/>
<script src="${markup.versionedContent('/assets/scripts/main.js')}"></script>
<xpm:if-enabled>
    <script src="${markup.versionedContent('/assets/scripts/xpm.js')}"></script>
</xpm:if-enabled>
<dxa:pluggableMarkup label="bottom-js"/>
<xpm:page page="${pageModel}"/>
<div id="xpmlite"></div>

<spring:eval expression="@pageTypeImagesConfig.getClientId()" var="clientId"/>
<spring:eval expression="@pageTypeImagesConfig.getRedirectUri()" var="redirectUri"/>
<spring:eval expression="@pageTypeImagesConfig.getOpenapiBaseurl()" var="openapiBaseurl"/>
<spring:eval expression="@pageTypeImagesConfig.getAuthorizationBaseurl()" var="authorizationBaseurl"/>
<spring:eval expression="@pageTypeImagesConfig.getContentServiceUrl()" var="contentServiceUrl"/>
<spring:eval expression="@pageTypeImagesConfig.getExperienceSpaceUrl()" var="experienceSpaceUrl"/>
<spring:eval expression="@pageTypeImagesConfig.getImagesAsJson()" var="pageTypeImagesJson"/>
<spring:eval expression="@pageTypeImagesConfig.isStaging()" var="isStaging"/>
<script type="text/javascript">
    function getPageTypeImages() {
        return ${pageTypeImagesJson};
    }
    function getConfig() {
        const config = {
            client_id: '${clientId}',
            redirect_uri: '${redirectUri}',
            openapi_baseurl: '${openapiBaseurl}',
            authorization_baseurl: '${authorizationBaseurl}',
            contentServiceUrl: '${contentServiceUrl}',
            experience_space_url: '${experienceSpaceUrl}',
            staging: '${isStaging}'
        };
        return config;
    }
</script>
<script src="https://cdn.tiny.cloud/1/8g1oxvrxgbbxlc6m8zzkfzq6js2uyrn04b6hg640ti8b8jq5/tinymce/6/tinymce.min.js" referrerpolicy="origin"></script>
<script type="text/javascript">
    if (window.getConfig?.().staging === "true") {
        const editorScript = document.createElement("script");
        editorScript.src = "/content/xpmlite/js/dxa-inline-DeRwDfmV.js";
        editorScript.defer = true;
        document.head.appendChild(editorScript);
        const dxaXpmliteScript = document.createElement("script");
        dxaXpmliteScript.src = "/content/xpmlite/js/dxa-xpmlite-DjYgAenx.js";
        editorScript.defer = true;
        document.head.appendChild(dxaXpmliteScript);
    }
</script>
</body>
</html>
