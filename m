From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rare: 1.12.0.237 -> 1.12.0.247
Date: Mon, 28 Dec 2026 13:56:06 +0000
Message-ID: <608482.c8152579737@nixpkgs.nixlore.dev>
In-Reply-To: <608482@nixpkgs.nixlore.dev>
References: <608482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608482#issuecomment-8152579737
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 608482`
Commit: [`c4e7207a3aa0202ebd9dea512b28fc2c4619e48e`](https://github.com/NixOS/nixpkgs/commit/c4e7207a3aa0202ebd9dea512b28fc2c4619e48e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c4e7207a3aa0202ebd9dea512b28fc2c4619e48e..pull/608482/head))
Merge: [`ce3a88daf47091115f5608f3c44b433b9b9bd5bb`](https://github.com/NixOS/nixpkgs/commit/ce3a88daf47091115f5608f3c44b433b9b9bd5bb)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/52309194279/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/r45bhnmvwvknqpflmlmixmmsf38mfpdr-rare-1.12.0.247 \
  /nix/store/j9q4kyw4jv9x2pwgwg1wnknh3c0m75zj-rare-1.12.0.247-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/6s0n0k0bjsl9avgh04f1q5zh700wjc3y-rare-1.12.0.247 \
  /nix/store/rgd2sp9y2w6s7jswx58gilwds7j15pvf-rare-1.12.0.247-dist
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- rare

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- rare
