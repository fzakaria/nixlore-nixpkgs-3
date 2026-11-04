From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pulumi-aws: 7.43.0 -> 7.58.0
Date: Wed, 04 Nov 2026 09:10:24 +0000
Message-ID: <508848.c6627068742@nixpkgs.nixlore.dev>
In-Reply-To: <508848@nixpkgs.nixlore.dev>
References: <508848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508848#issuecomment-6627068742
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104091024.6-u53EzhTBBIpqZXPDbBmdl87hI5PE8B1ZnVTPDcbBU@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 508848`
Commit: [`f9071ccd513284b5f4c91c612b675592e42f7ea6`](https://github.com/NixOS/nixpkgs/commit/f9071ccd513284b5f4c91c612b675592e42f7ea6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f9071ccd513284b5f4c91c612b675592e42f7ea6..pull/508848/head))
Merge: [`f78820094a35f86fbe7d703835d58c718876394a`](https://github.com/NixOS/nixpkgs/commit/f78820094a35f86fbe7d703835d58c718876394a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41803404621/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8bn476w8d0lknkqsiy3pfp0bcbq1yk93-python3.14-pulumi-aws-7.53.0 \
  /nix/store/w3b3msskv6vczz8955vwziryv27qbzcz-python3.13-pulumi-aws-7.53.0 \
  /nix/store/wssy553gkszyg00ih5iv8n7zbiqs6xf8-python3.13-pulumi-aws-7.53.0-dist \
  /nix/store/ji69wswg9qn2621rligl5l3qc2yix851-python3.14-pulumi-aws-7.53.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rl25ax8sfgb65aixf9kc0psjnsb5nhdi-python3.14-pulumi-aws-7.53.0 \
  /nix/store/swrxkyg5v5gkksj0p7yygzi85fyplbnp-python3.13-pulumi-aws-7.53.0-dist \
  /nix/store/i1ynwbw9gq3zwspvwb6q3kfpakh8yqn4-python3.13-pulumi-aws-7.53.0 \
  /nix/store/vyf1ihrxy339j86pbj6yxx4018lnsl7v-python3.14-pulumi-aws-7.53.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/flk86k17lq34xxyy4xcisdfsb7rfdb8j-python3.14-pulumi-aws-7.53.0-dist \
  /nix/store/rx4ps1by12frwy6w5bgjzw7cy0l8f4da-python3.13-pulumi-aws-7.53.0 \
  /nix/store/iikhnhckvqx28panxgcfgz6ypsqpvfr7-python3.13-pulumi-aws-7.53.0-dist \
  /nix/store/hnr322j3m9j32g91hfzwh3i1350bgnij-python3.14-pulumi-aws-7.53.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.pulumi-aws
- python314Packages.pulumi-aws

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pulumi-aws
- python313Packages.pulumi-aws

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pulumi-aws
- python314Packages.pulumi-aws
