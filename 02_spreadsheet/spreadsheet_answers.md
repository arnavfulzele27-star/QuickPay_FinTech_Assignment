
# Spreadsheet Answers

## Cleaning Steps
- Standardized merchant names
- Converted dates into YYYY-MM-DD format
- Cleaned status values
- Extracted numeric risk scores
- Filled missing gateway regions
- Converted transaction amounts to USD

## Standardization Rules
- Merchant names converted to title case
- Status values normalized into captured, failed, chargeback
- Gateway regions standardized into APAC, EU, US

## Lookup and Enrichment Logic
- Merchant data enriched using merchant_master.csv
- Exchange rates mapped using transaction date and currency

## Final Answers
- Total rows processed: 30
- High risk transactions: 9
- High value transactions: 7

## Formula Samples
- amount_usd = raw_amount * usd_rate
- high_risk_flag logic based on risk_score and chargeback status
