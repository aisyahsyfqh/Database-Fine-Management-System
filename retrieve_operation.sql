/*Security checks all users in the system*/
SELECT user_ID, full_name, user_status
FROM UMT_User;

/*Show user details with associated fine*/
SELECT 
    f.fine_ID,
    u.full_name,
    u.user_status,
    f.fine_description,
    f.fine_date,
    f.fine_status
FROM Fine f
JOIN UMT_User u ON f.user_ID = u.user_ID
LEFT JOIN Payment p ON f.fine_ID = p.fine_ID;

/* view security personnel activity*/
SELECT 
    sp.personnel_name,
    f.fine_ID,
    f.fine_description,
    f.fine_date
FROM Fine f
JOIN Security_Personnel sp 
ON f.personnel_ID = sp.personnel_ID;

/*view all unpaid fines*/
SELECT 
    f.fine_ID,
    u.full_name,
    f.fine_description,
    f.fine_date,
    f.fine_status
FROM Fine f
JOIN UMT_User u ON f.user_ID = u.user_ID
WHERE f.fine_status = 'Unpaid';

/*view payment details for paid fines*/
SELECT 
    p.payment_ID,
    f.fine_ID,
    u.full_name,
    p.payment_amount,
    p.payment_date,
    p.receipt_number
FROM Payment p
JOIN Fine f ON p.fine_ID = f.fine_ID
JOIN UMT_User u ON f.user_ID = u.user_ID;

/*view fines with payment status*/
SELECT 
    f.fine_ID,
    u.full_name,
    f.fine_description,
    f.fine_status,
    p.payment_amount,
    p.payment_date
FROM Fine f
LEFT JOIN Payment p ON f.fine_ID = p.fine_ID
JOIN UMT_User u ON f.user_ID = u.user_ID;

/*view total fines and pending fines*/
SELECT 
    COUNT(fine_ID) AS total_fines,
    SUM(CASE WHEN fine_status = 'Unpaid' THEN 1 ELSE 0 END) AS pending_fines
FROM Fine;

/*view report generated*/
SELECT 
    report_type,
    generated_date,
    total_fines,
    pending_fines
FROM Report;

/*user log-in and check fines*/
SELECT 
    f.fine_ID,
    f.fine_description,
    f.fine_date,
    f.fine_status
FROM Fine f
WHERE f.user_ID = 'S001';

/*count fines by user status (student/staff)*/
SELECT 
    u.user_status,
    COUNT(f.fine_ID) AS total_fines
FROM Fine f
JOIN UMT_User u ON f.user_ID = u.user_ID
GROUP BY u.user_status;








 




