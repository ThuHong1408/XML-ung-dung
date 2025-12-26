<serviceList>{
    for $s in /invoice/services/service
    return
        <service>
            <name>{ $s/name/text() }</name>
            <quantity>{ $s/quantity/text() }</quantity>
            <unitPrice>{ $s/unitPrice/text() }</unitPrice>
            <amount>{ $s/amount/text() }</amount>
        </service>
}</serviceList>
