From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goland: 2026.3.0.1 -> 2026.3.2
Date: Wed, 11 Nov 2026 12:21:39 +0000
Message-ID: <585984.c6795667210@nixpkgs.nixlore.dev>
In-Reply-To: <585984@nixpkgs.nixlore.dev>
References: <585984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585984#issuecomment-6795667210
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261111122139.3U24JSxTf6-TP2_Sd8euQzJzAVlsVWaAiZ_JHD_QESk@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585984`
Commit: [`0cb87065acd4241df97028969b3ffbb629cae16c`](https://github.com/NixOS/nixpkgs/commit/0cb87065acd4241df97028969b3ffbb629cae16c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0cb87065acd4241df97028969b3ffbb629cae16c..pull/585984/head))
Merge: [`3bb014ab23ceec695b86f5e7d676be52174b8cc5`](https://github.com/NixOS/nixpkgs/commit/3bb014ab23ceec695b86f5e7d676be52174b8cc5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43018611789/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bps6r6d3w43l999bqwqqsqqq1w4abd9f-goland-2026.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/709kldb8gjkxjzv4nfxi0ak5cb4yzcfq-goland-2026.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rwxz5viib1z3baw3srgikrvlahl5wz3r-goland-2026.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- goland

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- goland

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- goland
