# Block Gap Jump Trap

### Drosera Hoodi Testnet Proof of Concept

## Overview

Block Gap Jump Trap is a deterministic Drosera trap deployed on Hoodi testnet that detects abnormal jumps in block progression.

It monitors consecutive sampled block numbers and triggers a response if the gap between them exceeds a predefined threshold.

This trap is designed as a clean, minimal, fully Drosera-compliant Proof of Concept.

---

## What It Detects

If:

```
latest_block - previous_block > 5
```

the trap triggers an alert.

This may indicate irregular block progression or sampling anomalies.

---

## Design Principles

This implementation strictly follows Drosera guidelines:

* Implements `ITrap`
* Stateless
* Deterministic
* No constructor arguments
* No storage dependency
* No external contract calls
* No timestamp or randomness usage
* Planner-safe empty data guards
* ABI-aligned response payload

---

## Trap Logic

### collect()

Returns the current block number:

```
abi.encode(block.number)
```

### shouldRespond(bytes[] calldata data)

* Requires `block_sample_size = 2`
* `data[0]` = latest block
* `data[1]` = previous block
* Computes block gap
* Triggers only if gap > 5

Returned payload:

```
abi.encode(latest, previous, gap)
```

---

## Response Contract

The Drosera relay calls:

```
respondWithBlockGapAlert(uint256,uint256,uint256)
```

on the deployed responder contract.

The responder emits:

```
event BlockGapDetected(
    address caller,
    uint256 latest,
    uint256 previous,
    uint256 gap
);
```

No operator address assumptions are made. The caller is the relay.

---

## Deployment Details

### Network

Hoodi Testnet
Chain ID: 560048
RPC: [https://ethereum-hoodi-rpc.publicnode.com](https://ethereum-hoodi-rpc.publicnode.com)

### Deployed Contracts

Trap:
`0x0c3b2F9d9146B710Bfb342e293d69069B9d17DE1`

Responder:
`0x50e66ED11a4459284A3f3Aa5eF073a3d4ca1582b`

---

## drosera.toml Configuration

```
block_sample_size = 2
response_function = "respondWithBlockGapAlert(uint256,uint256,uint256)"
```

The response payload matches the function signature exactly.

---

## Testing

### Collect

```
cast call <TrapAddress> "collect()(bytes)" --rpc-url <RPC>
```

### Simulate Large Jump

Encode two values:

```
110 and 100
```

Expected result:

```
true
```

---

## Security Notes

This is a deterministic anomaly detector designed as a relay-wiring reference implementation.

It intentionally avoids:

* Stateful comparisons
* On-chain configuration
* External state reads
* Non-deterministic sources

This ensures consistent behavior across multiple Drosera operators.

---

## Purpose

This PoC demonstrates:

* Correct end-to-end Drosera trap wiring
* Deterministic historical comparison logic
* Proper ABI-aligned response encoding
* Hoodi deployment and integration

---