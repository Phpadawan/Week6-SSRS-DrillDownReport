CREATE PROCEDURE spGetInvoices
    @VendorID INT = NULL
AS
BEGIN
    SELECT
        i.InvoiceID,
        v.VendorName,
        i.VendorID,
        i.InvoiceNumber,
        i.InvoiceDate,
        i.InvoiceDueDate,
        i.PaymentDate,
        i.InvoiceTotal,
        i.PaymentTotal,
        i.CreditTotal
    FROM AP.dbo.Invoices i
    INNER JOIN AP.dbo.Vendors v ON i.VendorID = v.VendorID
    WHERE @VendorID IS NULL OR i.VendorID = @VendorID
    ORDER BY v.VendorName, i.InvoiceDate;
END
GO


-- Test
EXEC spGetInvoices
EXEC spGetInvoices @VendorID = 34