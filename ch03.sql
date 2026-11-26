SELECT cust_name,
       cust_year_of_birth,
       CASE WHEN TRUNC((TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth) / 10) = 1 THEN '10대'
            WHEN TRUNC((TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth) / 10) = 2 THEN '20대'
            WHEN TRUNC((TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth) / 10) = 3 THEN '30대'
            WHEN TRUNC((TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth) / 10) = 4 THEN '40대'
            WHEN TRUNC((TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth) / 10) = 5 THEN '50대'
            WHEN TRUNC((TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth) / 10) = 6 THEN '60대'
            WHEN TRUNC((TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth) / 10) = 7 THEN '70대'
            WHEN TRUNC((TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth) / 10) = 8 THEN '80대'
            WHEN TRUNC((TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth) / 10) = 9 THEN '90대'
            ELSE '기타' END AS new_generation
  FROM customers;