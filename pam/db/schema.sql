CREATE TABLE IF NOT EXISTS players(
    player_id TEXT PRIMARY KEY,

    balance_cents BIGINT NOT NULL
        CHECK (balance_cents >= 0),

    withdrawals_frozen BOOLEAN NOT NULL DEFAULT FALSE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()   
);


CREATE TABLE IF NOT EXISTS transactions (
    transaction_id UUID PRIMARY KEY,

    player_id TEXT NOT NULL
        REFERENCES players(player_id)
        ON DELETE RESTRICT,

    amount_cents BIGINT NOT NULL
        CHECK (amount_cents > 0),

    status TEXT NOT NULL 
        CHECK (status IN ('pending','success','failed')),

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);


CREATE INDEX IF NOT EXISTS idx_transactions_player_id
    ON transactions(player_id);

CREATE INDEX IF NOT EXISTS idx_transactions_status
    ON transactions(status);