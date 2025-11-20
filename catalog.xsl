<?xml version="1.0"?>

<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:template match="/">
        <html>
            <body>
                <table>
                    <tr>
                        <th>Product name</th>
                        <th>Category</th>
                        <th>Price</th>
                        <th>Description</th>
                        <th>Tags</th>
                    </tr>
                    <xsl:for-each select="catalog/product">
                        <tr>
                            <td><xsl:value-of select="name"/></td>
                            <td><xsl:value-of select="category"/></td>
                            <td><xsl:value-of select="price"/></td>
                            <td><xsl:value-of select="description"/></td>
                            <td>
                                <xsl:for-each select="tags/tag">
                                    <xsl:value-of select="."/><br />
                                    </xsl:for-each>
                                </td>
                            </tr>
                        </xsl:for-each>
                    </table>
                    <select name="categories" id="categories">
                        <xsl:for-each select="catalog/product">
                            <option value="{category}">
                                <xsl:value-of select="category"/>
                            </option>
                        </xsl:for-each>
                    </select>
                <p>Total number of products: <xsl:value-of select="count(catalog/product)" /></p>
                </body>
            </html>
        </xsl:template>
    </xsl:stylesheet>