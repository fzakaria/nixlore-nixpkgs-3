From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nezha: 2.12.1 -> 2.13.0; nezha-agent: 2.5.2 -> 2.12.3; nezha-theme-admin: 2.7.1 -> 2.13.0; nezha-theme-user: 2.7.0 -> 2.8.0
Date: Thu, 17 Dec 2026 18:08:34 +0000
Message-ID: <598215.c7815843546@nixpkgs.nixlore.dev>
In-Reply-To: <598215@nixpkgs.nixlore.dev>
References: <598215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598215#issuecomment-7815843546
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217180834.VKDmFjXDRpFWeW0puINkm0CGjoMM8shjWEkfgRjzcXA@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 598215`
Commit: [`636374c2b8e0f12d7dd53c198f06171d61260245`](https://github.com/NixOS/nixpkgs/commit/636374c2b8e0f12d7dd53c198f06171d61260245) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/636374c2b8e0f12d7dd53c198f06171d61260245..pull/598215/head))
Merge: [`11d7d9fb484971d97244eec67b4e85266b40e614`](https://github.com/NixOS/nixpkgs/commit/11d7d9fb484971d97244eec67b4e85266b40e614)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/50119241168/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/fqvwif0il2mrks6qw62hnfv73hyria6w-nezha-2.12.2 \
  /nix/store/g7v6ky8mvwin1m06f3i6lm2s8jb7l8qy-nezha-theme-admin-2.12.0 \
  /nix/store/a9pwzslsmrd045bnhzs2alm8sgzhyvxf-nezha-agent-2.12.0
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
  /nix/store/z3j43lrwnhyr0d8h9hhriwdkbzp3mdqx-nezha-agent-2.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/d8wn7a2lghs0b39agbfx0w18jb94ph4p-nezha-2.12.2 \
  /nix/store/wk4i616hdrv810z4p6mk1inh19ibrnmi-nezha-agent-2.12.0 \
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
:white_check_mark: 3 packages built:

- nezha
- nezha-agent
- nezha-theme-admin
