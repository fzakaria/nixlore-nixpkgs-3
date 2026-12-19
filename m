From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bold: 0.2.0 -> 0.2.0-unstable-2025-07-22
Date: Sat, 19 Dec 2026 14:29:20 +0000
Message-ID: <604323.c7868811282@nixpkgs.nixlore.dev>
In-Reply-To: <604323@nixpkgs.nixlore.dev>
References: <604323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604323#issuecomment-7868811282
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 604323 --tests`
Commit: [`b4aa0572b30236afe64cf276e4b138562c973d0c`](https://github.com/NixOS/nixpkgs/commit/b4aa0572b30236afe64cf276e4b138562c973d0c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b4aa0572b30236afe64cf276e4b138562c973d0c..pull/604323/head))
Merge: [`bd834f844ab906d4d8192647a1e1c3d2e384b718`](https://github.com/NixOS/nixpkgs/commit/bd834f844ab906d4d8192647a1e1c3d2e384b718)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/50498352394/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/05zh3v1h5r4b4jr1gmizcs00bn8r0pgb-bold-0.2.0-unstable-2025-07-22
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

- bold
