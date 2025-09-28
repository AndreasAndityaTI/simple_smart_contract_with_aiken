use cardano/transaction.{OutputReference}

validator hello_world {
  spend(
    _datum: Option<Data>,
    _redeemer: Data,
    _utxo: OutputReference,
    _self: Data,
  ) {
    True
  }

  else(_) {
    fail
  }
}
