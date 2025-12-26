<html>
  <body>
    <table border="1">
      <tr>
        <th>Tên dịch vụ</th>
        <th>Số lượng</th>
        <th>Đơn giá</th>
        <th>Thành tiền</th>
      </tr>
      {
        for $s in /invoice/services/service
        return
          <tr>
            <td>{ $s/name/text() }</td>
            <td>{ $s/quantity/text() }</td>
            <td>{ $s/unitPrice/text() }</td>
            <td>{ $s/amount/text() }</td>
          </tr>
      }
    </table>
  </body>
</html>
