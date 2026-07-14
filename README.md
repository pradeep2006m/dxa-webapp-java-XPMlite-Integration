# dxa-webapp-java-XPMlite-Integration
Customized DXA Java Framework & Core Module adding XPMLite in-context editing support with staging-based configuration.

This repository is a customized fork of the RWS Digital Experience Accelerator (DXA) Java Web Application, modified to add XPMLite in-context editing integration.

What's Customized

Changes are isolated to two modules:

1. dxa-framework > dxa-common-api
2. dxa-module-core

dxa-module-core:
---------------
GeneralPage.jsp — Loads the XPMLite editor scripts conditionally when the page is in staging mode, using configuration exposed by PageTypeImagesConfig.


dxa-common-api:
--------------
MarkupImpl.java — Adds data attributes (data-fieldname, data-index, data-region, etc.) to rendered markup so XPMLite can identify and target individual fields/regions for in-context editing.


Configuration

Add the following to dxa-webapp's /dxa.properties:

# XPM Lite
client_id=
redirect_uri=
openapi_baseurl=
authorization_baseurl=
contentServiceUrl=
experience_space_url=

Build:
-----

Requires: JDK 17+, Maven 3.2+, and Tomcat 10.

> mvn clean package -DskipTests

Original Project

For general DXA documentation, compatibility matrices, and framework details, see the upstream project: https://github.com/RWS/dxa-web-application-java
