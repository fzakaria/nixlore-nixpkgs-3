From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] putzen: 3.3.3 -> 3.3.4
Date: Fri, 18 Dec 2026 10:06:03 +0000
Message-ID: <602832.c7837159489@nixpkgs.nixlore.dev>
In-Reply-To: <602832@nixpkgs.nixlore.dev>
References: <602832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602832#issuecomment-7837159489
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 602832`
Commit: [`09ee6adac103b7c480fb48cdc224b8365f3ea5f8`](https://github.com/NixOS/nixpkgs/commit/09ee6adac103b7c480fb48cdc224b8365f3ea5f8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/09ee6adac103b7c480fb48cdc224b8365f3ea5f8..pull/602832/head))
Merge: [`16008f4bb88aab1082d51fcc0d997b26cc65df09`](https://github.com/NixOS/nixpkgs/commit/16008f4bb88aab1082d51fcc0d997b26cc65df09)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/50140679417/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/jlqav2vcyms58lwfq1fhdj89bswilkfv-putzen-3.3.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/1varyqlmvma7a8fd8kr0dzr6dy2lrd9k-putzen-3.3.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/4zk71diqc5hry8fcmj550pswzqs5d08g-putzen-3.3.4
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- putzen

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- putzen

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- putzen
