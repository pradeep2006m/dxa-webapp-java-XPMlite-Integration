package com.sdl.dxa.modules.core.model.entity;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.sdl.webapp.common.api.mapping.semantic.annotations.SemanticEntity;
import com.sdl.webapp.common.api.mapping.semantic.annotations.SemanticProperty;
import com.sdl.webapp.common.api.model.RichText;
import com.sdl.webapp.common.api.model.entity.AbstractEntityModel;
import com.sdl.webapp.common.api.model.entity.MediaItem;
import lombok.Data;
import lombok.EqualsAndHashCode;

import static com.sdl.webapp.common.api.mapping.semantic.config.SemanticVocabulary.SCHEMA_ORG;

@SemanticEntity(entityName = "ArticleBody", vocabulary = SCHEMA_ORG, prefix = "s", public_ = true)
@Data
@EqualsAndHashCode(callSuper = true)
public class Paragraph extends AbstractEntityModel {

    @JsonProperty("Subheading")
    @SemanticProperty("s:subheading")
    private String subheading;

    @JsonProperty("Content")
    @SemanticProperty("s:content")
    private RichText content;

    @JsonProperty("Media")
    @SemanticProperty("s:media")
    private MediaItem media;

    @JsonProperty("Caption")
    @SemanticProperty("s:caption")
    private String caption;
}
