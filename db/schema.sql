CREATE TYPE customer_type AS ENUM ('individual', 'company');
CREATE TYPE charge_status AS ENUM ('pending', 'paid', 'overdue', 'canceled');

CREATE TABLE tenants (
  id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name TEXT NOT NULL,
  cnpj TEXT NOT NULL UNIQUE,
  country TEXT NOT NULL,
  address TEXT
);

CREATE TABLE users (
  id BIGINT GENERATED ALWAYS  AS IDENTITY PRIMARY KEY,
  name TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  password_hash TEXT NOT NULL,
  tenant_id BIGINT NOT NULL REFERENCES tenants (id)
);

CREATE TABLE customers (
  id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  tenant_id BIGINT NOT NULL REFERENCES tenants (id), 
  document TEXT NOT NULL,
  name TEXT NOT NULL,
  type customer_type NOT NULL,
  UNIQUE (tenant_id, document)
);

CREATE TABLE charges (
  id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  tenant_id BIGINT NOT NULL REFERENCES tenants (id),
  customer_id BIGINT NOT NULL REFERENCES customers (id),
  status charge_status NOT NULL DEFAULT 'pending',
  amount_cents INTEGER NOT NULL CHECK (amount_cents > 0),
  due_date DATE NOT NULL,
  paid_at TIMESTAMPTZ
);
