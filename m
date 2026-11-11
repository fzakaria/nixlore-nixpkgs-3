From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.doclang: 0.11.0 -> 0.12.0
Date: Wed, 11 Nov 2026 14:45:45 +0000
Message-ID: <584476.c6798915800@nixpkgs.nixlore.dev>
In-Reply-To: <584476@nixpkgs.nixlore.dev>
References: <584476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584476#issuecomment-6798915800
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261111144545.KR0F5mN1poNnKXxZRzkiiz-Sybx7I31QaT4LtuS83vQ@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584476`
Commit: [`ceefe58ef7c05c9073af232cb0cf3822b9dd016c`](https://github.com/NixOS/nixpkgs/commit/ceefe58ef7c05c9073af232cb0cf3822b9dd016c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ceefe58ef7c05c9073af232cb0cf3822b9dd016c..pull/584476/head))
Merge: [`ee58dbb1f627054583f1a4a9476b1d9e67a076dd`](https://github.com/NixOS/nixpkgs/commit/ee58dbb1f627054583f1a4a9476b1d9e67a076dd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43039285971/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pww33l3qqsmlr921hvxkmfzfp431m2wb-python3.13-doclang-0.9.0 \
  /nix/store/4rrd04qvzvlzrhcga2079m8399sh88sz-python3.13-doclang-0.9.0-dist \
  /nix/store/b6d3lhcc5mj6vq31x0az3q3p2yn6d981-python3.14-doclang-0.9.0 \
  /nix/store/778aqsxp62fnij362jimmgnhw9nxcz25-python3.14-doclang-0.9.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0hpa0w9mxianzc59mys4zihywbhyymzn-python3.13-doclang-0.9.0-dist \
  /nix/store/hrf35isdgrdfh41bxsgxg1rh771pkj1s-python3.14-doclang-0.9.0-dist \
  /nix/store/cf2h7lhsbbfpgfnm2hl042mxi82yp9wk-python3.13-doclang-0.9.0 \
  /nix/store/76r3df1sdsq59rlqvak6ckihi3jckzpp-python3.14-doclang-0.9.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k3x3hmzs58q582zq971l10pn5prll7wi-python3.14-doclang-0.9.0 \
  /nix/store/00lxmqs4521q2vya5iclym1961hvh1zx-python3.13-doclang-0.9.0-dist \
  /nix/store/ingsswb8dd98n5dzf6fz6jvg263whmsa-python3.13-doclang-0.9.0 \
  /nix/store/cin4x851x7n53wr5k2g1gg7lisab4ab3-python3.14-doclang-0.9.0-dist
```
---
### `x86_64-linux`

  :x: 22 packages failed to build:

- python313Packages.deepsearch-toolkit
- docling
- python313Packages.docling
- python313Packages.docling-core
- docling-serve
- python313Packages.docling-mcp
- python313Packages.docling-jobkit
- python313Packages.docling-slim
- python313Packages.docling-parse
- python313Packages.docling-serve
- python314Packages.deepsearch-toolkit
- python314Packages.docling
- python314Packages.docling-core
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-parse
- python314Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.llama-index-node-parser-docling
- python314Packages.llama-index-readers-docling
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-docling

  :white_check_mark: 2 packages built:

- python313Packages.doclang
- python314Packages.doclang

---
### `aarch64-linux`

  :x: 22 packages failed to build:

- python313Packages.deepsearch-toolkit
- docling
- python313Packages.docling
- docling-serve
- python313Packages.docling-core
- python313Packages.docling-parse
- python313Packages.docling-mcp
- python313Packages.docling-slim
- python313Packages.docling-jobkit
- python313Packages.docling-serve
- python314Packages.deepsearch-toolkit
- python314Packages.docling
- python314Packages.docling-core
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-parse
- python314Packages.docling-serve
- python314Packages.docling-slim
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-docling
- python314Packages.llama-index-node-parser-docling
- python314Packages.llama-index-readers-docling

  :white_check_mark: 2 packages built:

- python313Packages.doclang
- python314Packages.doclang

---
### `aarch64-darwin` (sandbox = true)

  :x: 19 packages failed to build:

- docling
- python313Packages.deepsearch-toolkit
- python313Packages.docling
- python313Packages.docling-core
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-parse
- python313Packages.docling-slim
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-docling
- python314Packages.deepsearch-toolkit
- python314Packages.docling
- python314Packages.docling-core
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-parse
- python314Packages.docling-slim
- python314Packages.llama-index-node-parser-docling
- python314Packages.llama-index-readers-docling

  :white_check_mark: 2 packages built:

- python313Packages.doclang
- python314Packages.doclang
