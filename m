From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nezha: 2.12.1 -> 2.13.0; nezha-agent: 2.5.2 -> 2.12.3; nezha-theme-admin: 2.7.1 -> 2.13.0; nezha-theme-user: 2.7.0 -> 2.8.0
Date: Sun, 06 Dec 2026 17:32:35 +0000
Message-ID: <598215.c7461692283@nixpkgs.nixlore.dev>
In-Reply-To: <598215@nixpkgs.nixlore.dev>
References: <598215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598215#issuecomment-7461692283
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206173235.uRD9SZLNsupsDgG9kEKz40Tn0vDdrtPaU_1j5TTK_A8@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 598215`
Commit: [`bffcf28a17d41084455f8ec6d6503af2d8699ce9`](https://github.com/NixOS/nixpkgs/commit/bffcf28a17d41084455f8ec6d6503af2d8699ce9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bffcf28a17d41084455f8ec6d6503af2d8699ce9..pull/598215/head))
Merge: [`9de89b158a901267cacbc7878099666dd28a542a`](https://github.com/NixOS/nixpkgs/commit/9de89b158a901267cacbc7878099666dd28a542a)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/47678362935/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/fsp4nrfsg71jlwmgwdxckjvjawb7js5x-nezha-2.11.1 \
  /nix/store/7995cli109gapd8qnys3w10vfd6d03ns-nezha-theme-admin-2.9.1 \
  /nix/store/9z9fhgj2mkna0l07ip7akpiciyw2b8p8-nezha-agent-2.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/9can3wvq1blcqrw3dfx834gnn2l9f8dg-nezha-2.11.1 \
  /nix/store/4zn63y38nr9ir3rqcp2nc19lqp55q5n7-nezha-theme-admin-2.9.1 \
  /nix/store/s36f389anq8r780qbsxc6v4ydz83jz8j-nezha-agent-2.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/0c85k80x92np9bfinmxp4ji34llh5jnz-nezha-2.11.1 \
  /nix/store/9rv0s231cby821yrd332kgv1mfbjgl8b-nezha-agent-2.5.1 \
  /nix/store/4j92dpaahmlc54dmgkmi6ll5wjpbnxpy-nezha-theme-admin-2.9.1
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- nezha-agent
- nezha-theme-admin
- nezha

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- nezha-agent
- nezha-theme-admin
- nezha

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- nezha
- nezha-agent
- nezha-theme-admin
