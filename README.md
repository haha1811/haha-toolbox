# haha-toolbox

A small Linux toolbox for personal SRE / sysadmin workflows.

This repo provides:
- `hello-sre`: a tiny helper to print basic runtime info
- `nft-safe-apply`: safely apply nftables rules with safety checks / rollback workflow
- `nft-safe-cancel`: rollback / cancel nftables rules safely

## Folder structure

```text
haha-toolbox/
├── tools/
│   ├── hello-sre/hello-sre
│   ├── nft-safe-apply/nft-safe-apply
│   └── nft-safe-cancel/nft-safe-cancel
├── man/
│   ├── hello-sre.1
│   ├── nft-safe-apply.1
│   └── nft-safe-cancel.1
└── install/
    └── install.sh

