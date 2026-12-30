CREATE DATABASE IF NOT EXISTS paywave;
USE paywave;

CREATE TABLE merchants (
    merchant_id VARCHAR(6) PRIMARY KEY,
    merchant_name VARCHAR(80) NOT NULL,
    category VARCHAR(30) NOT NULL,
    city VARCHAR(40) NOT NULL,
    onboarded_on DATE NOT NULL,
    mdr_pct DECIMAL(4,2) NOT NULL,
    CHECK (mdr_pct >= 0)
);

CREATE TABLE campaigns (
    campaign_id VARCHAR(6) PRIMARY KEY,
    campaign_name VARCHAR(60) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    cashback_pct DECIMAL(5,2) NOT NULL,
    max_cashback DECIMAL(8,2) NOT NULL,
    audience VARCHAR(20) NOT NULL,
    CHECK (end_date >= start_date),
    CHECK (cashback_pct >= 0),
    CHECK (max_cashback >= 0)
);

CREATE TABLE users (
    user_id VARCHAR(8) PRIMARY KEY,
    full_name VARCHAR(80) NOT NULL,
    gender CHAR(1),
    date_of_birth DATE,
    city VARCHAR(40),
    signup_date DATE NOT NULL,
    kyc_level VARCHAR(10) NOT NULL,
    device_os VARCHAR(10) NOT NULL,
    referred_by VARCHAR(8),
    signup_campaign VARCHAR(6),

    FOREIGN KEY (referred_by)
        REFERENCES users(user_id),

    FOREIGN KEY (signup_campaign)
        REFERENCES campaigns(campaign_id)
);

CREATE TABLE transactions (
    txn_id BIGINT PRIMARY KEY,
    user_id VARCHAR(8) NOT NULL,
    merchant_id VARCHAR(6),
    txn_type VARCHAR(10) NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    txn_time DATETIME NOT NULL,
    status VARCHAR(10) NOT NULL,
    bank_partner VARCHAR(20) NOT NULL,
    cashback DECIMAL(8,2) DEFAULT 0,
    campaign_id VARCHAR(6),

    FOREIGN KEY (user_id)
        REFERENCES users(user_id),

    FOREIGN KEY (merchant_id)
        REFERENCES merchants(merchant_id),

    FOREIGN KEY (campaign_id)
        REFERENCES campaigns(campaign_id),

    CHECK (amount > 0),
    CHECK (status IN ('Success','Failed','Pending')),
    CHECK (txn_type IN (
        'P2M','P2P','Bill Pay',
        'Recharge','Add Money'
    ))
);

CREATE TABLE refunds (
    refund_id VARCHAR(10) PRIMARY KEY,
    txn_id BIGINT NOT NULL,
    refund_amount DECIMAL(12,2) NOT NULL,
    refund_date DATE NOT NULL,
    reason VARCHAR(40) NOT NULL,

    FOREIGN KEY (txn_id)
        REFERENCES transactions(txn_id),

    CHECK (refund_amount > 0)
);