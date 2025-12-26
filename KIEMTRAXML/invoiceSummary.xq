<invoiceSummary>
    <invoiceNumber>{ /invoice/invoiceNumber/text() }</invoiceNumber>
    <customer>{ /invoice/customerName/text() }</customer>
    <date>{ /invoice/date/text() }</date>

    <services>
    {
        for $s in /invoice/services/service
        return (
            <service>
                <name>{ $s/name/text() }</name>
                <type>{ $s/type/text() }</type>
                <quantity unit="{$s/quantity/@unit}">
                    { $s/quantity/text() }
                </quantity>
                <unitPrice>{ $s/unitPrice/text() }</unitPrice>
                <amount>{ $s/amount/text() }</amount>
            </service>
        )
    }
    </services>

    <total>{ sum(/invoice/services/service/amount) }</total>
</invoiceSummary>
