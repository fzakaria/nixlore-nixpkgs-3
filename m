From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-ide: keep darwin bundle signature
Date: Thu, 31 Dec 2026 14:13:39 +0000
Message-ID: <609563.c8256295283@nixpkgs.nixlore.dev>
In-Reply-To: <609563@nixpkgs.nixlore.dev>
References: <609563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609563#issuecomment-8256295283
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 609563`
Commit: [`a7053c2b187949596b78b5f9b66811ba5bae2e99`](https://github.com/NixOS/nixpkgs/commit/a7053c2b187949596b78b5f9b66811ba5bae2e99) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a7053c2b187949596b78b5f9b66811ba5bae2e99..pull/609563/head))
Merge: [`a588253d66b06e601606aa60cfd7a820a06763cc`](https://github.com/NixOS/nixpkgs/commit/a588253d66b06e601606aa60cfd7a820a06763cc)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/52974083539/attempts/3

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/fvbazcb9h4sklm0995mni0ydbgpaszg6-antigravity-ide-2.10.0
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- antigravity-ide
