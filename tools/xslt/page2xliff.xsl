<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns="urn:oasis:names:tc:xliff:document:2.0"
>
  <!--
    page2xliff.xsl generates a localization spec for a given page.
  -->

  <xsl:output method="xml" indent="yes" version="1.0"/>
  <xsl:param name="verbose" as="xs:boolean" required="no">false</xsl:param>
  <xsl:param name="srcLang" as="xs:language" required="no">en</xsl:param>
  <xsl:param name="lang" as="xs:language" required="yes"/>
  <xsl:param name="fileId" as="xs:string" required="yes"/>

  <xsl:template match="page">
    <xliff xmlns="urn:oasis:names:tc:xliff:document:2.0" version="2.0" srcLang="{$srcLang}" trgLang="{$lang}">
      <file id="{$fileId}">
        <xsl:apply-templates/>
      </file>
    </xliff>
  </xsl:template>

  <xsl:template name="model"/>

  <xsl:template match="description/contents[@xml:lang!=$srcLang]"/>

  <xsl:template match="description/contents[@xml:lang=$srcLang]">
    <unit id="description">
      <xsl:apply-templates/>
    </unit>
  </xsl:template>

  <xsl:template match="contents/p">
    <segment id="{generate-id()}">
      <source><xsl:apply-templates/></source>
      <target></target>
    </segment>
  </xsl:template>

  <xsl:template match="a">
    <pc id="{generate-id()}" type="link"><xsl:apply-templates/></pc>
  </xsl:template>

  <xsl:template match="em">
    <pc id="{generate-id()}" type="fmt"><xsl:apply-templates/></pc>
  </xsl:template>

  <xsl:template match="div|span">
    <pc id="{generate-id()}" type="other"><xsl:apply-templates/></pc>
  </xsl:template>

  <xsl:template match="fnref">
    <ph id="{generate-id()}" type="link"/>
  </xsl:template>

  <xsl:template match="description//al[@encoding='unicode']">
    <mrk id="{generate-id()}" translate="no"><xsl:apply-templates/></mrk>
  </xsl:template>

  <xsl:template match="description//al[@encoding='unicode']/text()">
    <xsl:value-of select="."/>
  </xsl:template>

  <xsl:template match="footnotes">
    <unit id="footnotes">
      <xsl:apply-templates/>
    </unit>
  </xsl:template>

  <xsl:template match="fn">
    <segment id="fn{@num}">
      <source><xsl:apply-templates/></source>
      <target></target>
    </segment>
  </xsl:template>

  <xsl:template match="texts/text">
    <unit id="{@id}">
      <xsl:apply-templates/>
    </unit>
  </xsl:template>

  <xsl:template match="frag/tr[@xml:lang=$srcLang]">
    <segment id="{@id}">
      <source><xsl:apply-templates/></source>
      <target></target>
    </segment>
  </xsl:template>

  <xsl:template match="text/tr[@xml:lang=$srcLang]">
    <segment id="{generate-id()}">
      <source><xsl:apply-templates/></source>
      <target></target>
    </segment>
  </xsl:template>

  <xsl:template match="tr[@xml:lang=$srcLang]/text()">
    <xsl:value-of select="."/>
  </xsl:template>

  <xsl:template match="(p|div|a|em|span|fn)/text()"><xsl:value-of select="."/></xsl:template>
  <xsl:template match="text()|@*"/>
</xsl:stylesheet>
