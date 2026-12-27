# Day 2 – TrustBank Database Exploration

## Question 1: How many branches are there, and in which cities?

**SQL Query:**

```sql
SELECT * FROM branches;
```

**Answer:**

TrustBank has 12 branches across 7 different cities.

---

## Question 2: Pick one customer from customers LIMIT 10. Using their customer_id, find their accounts by scrolling SELECT * FROM accounts LIMIT 50; — what types do they have?

**SQL Query:**

```sql
SELECT * FROM customers LIMIT 10;
```

**Selected Customer ID:** C00001

**Then checked:**

```sql
SELECT * FROM accounts LIMIT 50;
```

**Answer:**

Customer C00001 has a Savings account.

---

## Question 3: What values do you see in the channel column of transactions? Any strange ones?

**SQL Query:**

```sql
SELECT DISTINCT channel FROM transactions;
```

**Answer:**

The transaction channels include NEFT, ATM, UPI, IMPS, RTGS, Card, Branch, POS and some other variations.

Some unusual-looking values are NEFT-OUT, IMPS-P2A, CARD-POS, BR-CASH, ATM-WDL, UPI-P2M, UPI-P2P and RTGS-OUT. These may represent specific types of transactions.

---

## Question 4: Transactions column data types

**SQL Query:**

```sql
DESCRIBE transactions;
```

**Answer:**

The txn_datetime column stores the date and time of a transaction.

The txn_id and amount columns store numbers.

The account_id, txn_type, channel and category columns store text or codes.

---

## Question 5: Pick one loan row and explain each column in simple words.

**SQL Query:**

```sql
SELECT * FROM loans LIMIT 1;
```

**Answer:**

I selected loan LN000001.

- **Principal:** ₹18,19,000 is the original loan amount borrowed.
- **EMI:** ₹16,518.41 is the monthly payment.
- **Outstanding:** ₹14,80,211.25 is the remaining loan amount.
- **Overdue days:** 0 means the payment is not overdue.
- **Status:** Active means the loan is still running.

This helped me understand how a bank tracks loan payments and the remaining amount.
