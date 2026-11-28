/*delete fines*/
DELETE FROM Payment
WHERE fine_ID = 'F002';
DELETE FROM Fine
WHERE fine_ID = 'F003';

/*delete payment record*/
DELETE FROM Payment
WHERE payment_ID = 208;

/*delete report*/
DELETE FROM Report
WHERE report_ID = 105;



