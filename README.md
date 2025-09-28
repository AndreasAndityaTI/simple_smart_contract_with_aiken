# andreasanditya/smart_contract

A simple Aiken smart contract for the Cardano network.

## Validator: `hello_world`

This project contains a single, simple validator named `hello_world`. This validator has a `spend` function that always returns `True`, meaning anyone can spend funds locked at this contract's address.

### Validator Hash

```
d27ccc13fab5b782984a3d1f99353197ca1a81be069941ffc003ee75
```

### Addresses

*   **Mainnet:** `addr1w8f8enqnl26m0q5cfg73lxf4xxtu5x5phcrfjs0lcqp7uagvzr87n`
*   **Testnet:** `addr_test1wrf8enqnl26m0q5cfg73lxf4xxtu5x5phcrfjs0lcqp7uagh2hm3k`

## How to Use

To interact with this smart contract on the Cardano network, you will need to use a tool like `cardano-cli` or a library like Lucid or Mesh.

1.  **Lock Funds:** Send a transaction to the contract's address to lock funds.
2.  **Spend Funds:** Create a transaction that spends the funds from the contract. Since the validator always returns `True`, this transaction will always succeed.

## `cardano-cli` Example

Here is an illustrative example of how to interact with the smart contract using `cardano-cli` on a testnet.

### Step 1: Lock Funds at the Smart Contract Address

First, you need to send a transaction that locks some funds at the smart contract's address.

```bash
# (This is an illustrative command, you'll need to replace placeholders)
cardano-cli transaction build \
    --babbage-era \
    --testnet-magic <network_magic> \
    --tx-in <your_wallet_utxo> \
    --tx-out addr_test1wrf8enqnl26m0q5cfg73lxf4xxtu5x5phcrfjs0lcqp7uagh2hm3k+<amount_to_lock> \
    --tx-out-datum-hash <datum_hash> \ # Optional: for this contract, you can use a simple datum
    --change-address <your_wallet_address> \
    --out-file tx.body

# Then sign and submit
cardano-cli transaction sign --tx-body-file tx.body --signing-key-file <your_wallet_key>.skey --out-file tx.signed
cardano-cli transaction submit --tx-file tx.signed --testnet-magic <network_magic>
```

### Step 2: Spend the Funds from the Smart Contract

This is the step where you actually "run" the validator logic. You create a new transaction that takes the funds you just locked as an input.

```bash
# (This is an illustrative command, you'll need to replace placeholders)
cardano-cli transaction build \
    --babbage-era \
    --testnet-magic <network_magic> \
    --tx-in <the_utxo_at_the_contract_address> \
    --tx-in-script-file plutus.json \
    --tx-in-datum-value <datum_value> \
    --tx-in-redeemer-value <redeemer_value> \
    --tx-in-collateral <your_wallet_utxo_for_collateral> \
    --tx-out <your_wallet_address>+<amount_to_reclaim> \
    --change-address <your_wallet_address> \
    --protocol-params-file protocol.json \
    --out-file tx-spend.body

# Then sign and submit
cardano-cli transaction sign --tx-body-file tx-spend.body --signing-key-file <your_wallet_key>.skey --out-file tx-spend.signed
cardano-cli transaction submit --tx-file tx-spend.signed --testnet-magic <network_magic>
```