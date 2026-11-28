/*update user information*/
UPDATE UMT_User
SET 
	phone_number = '0135643221', 
    email = 'ctAisyah@gmail.com'
WHERE user_ID = 'S001';

/*update fine status*/
UPDATE Fine
SET fine_status = 'Paid'
WHERE fine_ID = 'F001';

/*update payments records after payment*/
UPDATE Payment
SET payment_amount = 50.00,
    payment_date = '2026-01-15'
WHERE fine_ID = 'F001';

/*update reports table*/
UPDATE Report
SET total_fines = 8,
    pending_fines = 4
WHERE report_ID = 101;

/*update payments amount*/
UPDATE Payment
SET payment_amount = 55.00
WHERE fine_ID = 'F001';




      
