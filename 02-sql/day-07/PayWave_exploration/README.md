\# PayWave Hyderabad – Business Understanding



\*\*Dataset ID:\*\* T22  

\*\*Trainee ID:\*\* AF05384264  

\*\*Company:\*\* PayWave Digital Payments Pvt. Ltd.



\## 1. About PayWave



PayWave is a digital wallet app. Users can pay shops by scanning QR codes, send money to friends, pay bills and recharge mobiles.



The company earns money through MDR fees from merchants. It also gives cashback to attract new users and keep existing users active.



\## 2. PayWave Business Story



1\. A user downloads PayWave and registers. Their details are stored in the users table.

2\. If the user joins through a campaign, the campaign is connected using the campaigns table.

3\. When the user pays a shop, the payment details are stored in the transactions table.

4\. The transactions table connects the payment with the user and merchant.

5\. If the user requests a refund, the refund details are stored in the refunds table.

6\. PayWave analyses these tables to understand payments, refunds, cashback and user activity.



\## 3. Main Database Tables



\- users – Stores registered user details.

\- merchants – Stores shop and business details.

\- campaigns – Stores cashback campaign details.

\- transactions – Stores all payment attempts.

\- refunds – Stores refund details.



\## 4. Table Relationships



The PayWave database contains five main tables: Users, Merchants, Campaigns, Transactions and Refunds.



These tables are connected using primary keys and foreign keys. These relationships help PayWave track user payments, merchant transactions, campaigns and refunds.



\- USERS.user\_id → TRANSACTIONS.user\_id

\- MERCHANTS.merchant\_id → TRANSACTIONS.merchant\_id

\- CAMPAIGNS.campaign\_id → USERS.signup\_campaign

\- CAMPAIGNS.campaign\_id → TRANSACTIONS.campaign\_id

\- TRANSACTIONS.txn\_id → REFUNDS.txn\_id

\- USERS.user\_id → USERS.referred\_by



!\[PayWave Table Relationship Diagram](PayWave\_Table\_Relationship.png)





