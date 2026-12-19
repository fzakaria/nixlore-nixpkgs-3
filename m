From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nezha: 2.12.1 -> 2.13.0; nezha-agent: 2.5.2 -> 2.12.3; nezha-theme-admin: 2.7.1 -> 2.13.0; nezha-theme-user: 2.7.0 -> 2.8.0
Date: Sat, 19 Dec 2026 08:08:42 +0000
Message-ID: <598215.c7863634339@nixpkgs.nixlore.dev>
In-Reply-To: <598215@nixpkgs.nixlore.dev>
References: <598215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598215#issuecomment-7863634339
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219080842.wWa0B_xQyyRx6laO2ilmPz86-Svx4W9Kxb2Li1fwiCs@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 598215`
Commit: [`616fb7b8388c39b4a0683291351e0f289999f879`](https://github.com/NixOS/nixpkgs/commit/616fb7b8388c39b4a0683291351e0f289999f879) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/616fb7b8388c39b4a0683291351e0f289999f879..pull/598215/head))
Merge: [`2615107ed6fdbf96b6530c0e5231f790a9a767bf`](https://github.com/NixOS/nixpkgs/commit/2615107ed6fdbf96b6530c0e5231f790a9a767bf)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/50462193962/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/g7v6ky8mvwin1m06f3i6lm2s8jb7l8qy-nezha-theme-admin-2.12.0 \
  /nix/store/fqvwif0il2mrks6qw62hnfv73hyria6w-nezha-2.12.2 \
  /nix/store/ahvp579rz3mi1p4qnxlqyqg9gwaqfgmi-nezha-agent-2.12.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/8n5ybvi9kxnr5awq5vv0fbyjxmvsm1kc-nezha-2.12.2 \
  /nix/store/mpzpc63zxd7yq5lfiry3i66bjcl8fn08-nezha-theme-admin-2.12.0 \
  /nix/store/8434ndspki2m0bda8l0ysxr1f1xdpsg3-nezha-agent-2.12.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/hy7lrslv5ylkzh2ppzkdz4xjd1bcaw20-nezha-theme-admin-2.12.0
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
:x: 2 packages failed to build:

- nezha
- nezha-agent
:white_check_mark: 1 package built:

- nezha-theme-admin
