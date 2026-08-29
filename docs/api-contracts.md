# Payment Reliability Lab — API Contracts

## Bank

### POST /payments

Submits a payment instruction to the simulated payment rail.

Request:

```json
{
  "transaction_id": "uuid",
  "player_id": "player-001",
  "amount_cents": 10000
}```

Successful response:

```json
{
  "transaction_id": "uuid",
  "status": "success"
}```
