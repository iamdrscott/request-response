<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:msg="http://example.com/ReqRes/1.0/"
    xmlns:nc="https://docs.oasis-open.org/niemopen/ns/model/niem-core/6.0/"
    exclude-result-prefixes="msg nc">

  <xsl:output method="xml" indent="yes"/>

  <!-- Match the NIEM-style Request -->
  <xsl:template match="/msg:Request">
    <!-- Default namespace is the simpleXML namespace -->
    <request xmlns="http://example.com/ReqRes/1.0/simpleXML">
      <!-- Map RequestID back to id -->
      <id>
        <xsl:value-of select="msg:RequestID"/>
      </id>

      <!-- For each RequestedItem, create an item -->
      <xsl:for-each select="msg:RequestedItem">
        <item>
          <name>
            <xsl:value-of select="nc:ItemName"/>
          </name>
          <quantity>
            <!-- If quantityUnitText exists, map it to units attribute -->
            <xsl:if test="nc:ItemQuantity/@nc:quantityUnitText">
              <xsl:attribute name="units">
                <xsl:value-of select="nc:ItemQuantity/@nc:quantityUnitText"/>
              </xsl:attribute>
            </xsl:if>
            <xsl:value-of select="nc:ItemQuantity"/>
          </quantity>
        </item>
      </xsl:for-each>
    </request>
  </xsl:template>

</xsl:stylesheet>
