<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
      xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="/">
<html>
<body>

<h2>Danh Sách Sản Phẩm</h2>

<table border="1" cellpadding="5">
    <tr>
        <th>Tên</th>
        <th>Giá</th>
        <th>Số lượng</th>
        <th>Thành tiền</th>
    </tr>

    <xsl:for-each select="Products/Product">
        <tr>
            <xsl:if test="@highlight='true'">
                <xsl:attribute name="style">color:red;font-weight:bold</xsl:attribute>
            </xsl:if>
            <td><xsl:value-of select="Name"/></td>
            <td><xsl:value-of select="Price"/></td>
            <td><xsl:value-of select="Quantity"/></td>
            <td><xsl:value-of select="Total"/></td>
        </tr>
    </xsl:for-each>

    <tr>
        <td colspan="3"><b>Tổng</b></td>
        <td><b><xsl:value-of select="sum(Products/Product/Total)"/></b></td>
    </tr>

</table>

</body>
</html>
</xsl:template>

</xsl:stylesheet>
