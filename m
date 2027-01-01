From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype-cli: 0.4.0 -> 0.5.4
Date: Fri, 01 Jan 2027 08:35:38 +0000
Message-ID: <584013.c8277101844@nixpkgs.nixlore.dev>
In-Reply-To: <584013@nixpkgs.nixlore.dev>
References: <584013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584013#issuecomment-8277101844
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 584013`
Commit: [`7983296cf702e509406002c4968bb33cc9638161`](https://github.com/NixOS/nixpkgs/commit/7983296cf702e509406002c4968bb33cc9638161) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7983296cf702e509406002c4968bb33cc9638161..pull/584013/head))
Merge: [`d91174dfb74fb3a0f8555063a9399f328da26015`](https://github.com/NixOS/nixpkgs/commit/d91174dfb74fb3a0f8555063a9399f328da26015)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/53111901114/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/v3xx7wiacvppfr91yyw9wc4rln0wk9aw-anytype-heart-0.51.16 \
  /nix/store/1n89k38ghaqifdpwzg64agqj056i2dmq-tantivy-go-1.0.7 \
  /nix/store/nfqgccgrsz1rszjn79c2d7kjh2rq506q-anytype-0.58.0 \
  /nix/store/4jgp9bpw4agzw91mc125slizw28y0vid-anytype-cli-0.5.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/plkgi5z2ci77qxs9w12vc2c4185igzms-tantivy-go-1.0.7 \
  /nix/store/1vl27zalcffhf8n7h50n4z4lpn4p9h0c-anytype-cli-0.5.4 \
  /nix/store/gmwmjw3wb1isclgz52bwmsqx6kjs12n8-anytype-0.58.0 \
  /nix/store/kfi3b00hgrnb11f7p2rp6px28cfzz3lv-anytype-heart-0.51.16
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/9bzflrlpdz4s3cmpqk21gy35w47a6n7x-tantivy-go-1.0.7
```
---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- anytype-cli
- tantivy-go
- anytype-heart
- anytype

---
### `aarch64-linux`
:white_check_mark: 4 packages built:

- anytype-cli
- tantivy-go
- anytype-heart
- anytype

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 1 package marked as broken and skipped:

- anytype-cli
:white_check_mark: 1 package built:

- tantivy-go
