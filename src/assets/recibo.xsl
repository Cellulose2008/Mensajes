<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" indent="yes"/>

  <xsl:template match="/recibo">
    <html>
      <head>
        <title>Recibo de Compra</title>
        <style>
          body { font-family: Arial, sans-serif; margin: 2em; }
          h1 { color: #4F46E5; }
          table { border-collapse: collapse; width: 100%; margin-bottom: 1em; }
          th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
          th { background: #F3F4F6; }
          .total { font-weight: bold; color: #059669; }
        </style>
      </head>
      <body>
        <h1>Recibo de Compra</h1>
        <table>
          <tr>
            <th>ID</th>
            <th>Nombre</th>
            <th>Descripción</th>
            <th>Precio</th>
          </tr>
          <xsl:for-each select="producto">
            <tr>
              <td><xsl:value-of select="id"/></td>
              <td><xsl:value-of select="nombre"/></td>
              <td><xsl:value-of select="descripcion"/></td>
              <td>$<xsl:value-of select="precio"/></td>
            </tr>
          </xsl:for-each>
        </table>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>