<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:s="http://example.com/ReqRes/1.0/simpleXML"
    xmlns:msg="http://example.com/ReqRes/1.0/"
    xmlns:nc="https://docs.oasis-open.org/niemopen/ns/model/niem-core/6.0/"
    exclude-result-prefixes="s">

  <xsl:output method="xml" indent="yes"/>

  <!-- Match the root request element in the source namespace -->
  <xsl:template match="/s:request">
    <msg:Request>
      <msg:RequestID>
        <!-- Use the source id value; replace with 'RequestID0' if you want it constant -->
        <xsl:value-of select="s:id"/>
      </msg:RequestID>

      <!-- For each item, create a RequestedItem -->
      <xsl:for-each select="s:item">
        <msg:RequestedItem>
          <nc:ItemName>
            <xsl:value-of select="s:name"/>
          </nc:ItemName>
          <nc:ItemQuantity>
            <!-- If there is a units attribute, map it to nc:quantityUnitText -->
            <xsl:if test="s:quantity/@units">
              <xsl:attribute name="nc:quantityUnitText">
                <xsl:value-of select="s:quantity/@units"/>
              </xsl:attribute>
            </xsl:if>
            <xsl:value-of select="s:quantity"/>
          </nc:ItemQuantity>
        </msg:RequestedItem>
      </xsl:for-each>
    </msg:Request>
  </xsl:template>

</xsl:stylesheet>
