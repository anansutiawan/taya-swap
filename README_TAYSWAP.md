# Tayswap - AMM Swap Contract

Tayswap adalah kontrak Automated Market Maker (AMM) yang mirip dengan Uniswap V2, dengan fungsi swap untuk pertukaran token.

## Struktur Kontrak

```
contracts/
├── TayswapPair.sol          # Kontrak utama dengan fungsi swap
├── TayswapERC20.sol         # ERC20 implementation untuk LP token
└── interfaces/
    ├── ITayswapPair.sol     # Interface untuk TayswapPair
    ├── ITayswapFactory.sol  # Interface untuk Factory
    └── ITayswapCallee.sol   # Interface untuk flash swap callback

script/
└── DeployTayswap.s.sol      # Script untuk deploy kontrak
```

## Fitur

- ✅ Swap tokens dengan constant product formula (x * y = k)
- ✅ Add/Remove liquidity (mint/burn)
- ✅ 0.15% trading fee
- ✅ Flash swap support
- ✅ Price oracle (cumulative prices)
- ✅ Reentrancy protection dengan lock modifier

## Fungsi Swap

Fungsi utama `swap()` memungkinkan pertukaran token:

```solidity
function swap(
    uint256 amount0Out,
    uint256 amount1Out,
    address to,
    bytes calldata data
) external lock
```

### Parameter:
- `amount0Out`: Jumlah token0 yang dikeluarkan
- `amount1Out`: Jumlah token1 yang dikeluarkan
- `to`: Alamat penerima token output
- `data`: Data opsional untuk flash swap callback

## Fee Structure

- Trading fee: 0.15% (15/10000)
- Protocol fee: 8/25 dari growth in sqrt(k) (jika feeTo di-set)

## Security Features

- Reentrancy protection dengan `lock` modifier
- Overflow protection untuk reserves
- K check untuk memastikan constant product invariant
- Minimum liquidity lock (1000 wei)

## Deployment

```bash
forge script script/DeployTayswap.s.sol:DeployTayswapScript \
    --rpc-url <RPC_URL> \
    --broadcast \
    --verify
```

## License

GPL-3.0

