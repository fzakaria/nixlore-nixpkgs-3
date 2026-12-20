From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nezha: 2.12.1 -> 2.13.0; nezha-agent: 2.5.2 -> 2.12.3; nezha-theme-admin: 2.7.1 -> 2.13.0; nezha-theme-user: 2.7.0 -> 2.8.0
Date: Sun, 20 Dec 2026 15:26:32 +0000
Message-ID: <598215.c7889341223@nixpkgs.nixlore.dev>
In-Reply-To: <598215@nixpkgs.nixlore.dev>
References: <598215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598215#issuecomment-7889341223
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220152632.L6N7s7ljsojUltqStCR3LBywcBIzK_LNVPzGoXjm8cM@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 598215`
Commit: [`b2de6455c7023eccb7cbc705ad1e2cc051e8c791`](https://github.com/NixOS/nixpkgs/commit/b2de6455c7023eccb7cbc705ad1e2cc051e8c791) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b2de6455c7023eccb7cbc705ad1e2cc051e8c791..pull/598215/head))
Merge: [`1cd3be6dabe38f8579d59b79c5fb79d868154e6c`](https://github.com/NixOS/nixpkgs/commit/1cd3be6dabe38f8579d59b79c5fb79d868154e6c)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/50642050054/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/ihcyagfa7ry9z06jkrfc4yk1hyb1ahha-nezha-theme-admin-2.12.1 \
  /nix/store/xn0isj4ax40fjg0q0mv8x53hvnivsb41-nezha-theme-user-2.7.2 \
  /nix/store/ls17xvwd992xn0gxsj73q62aqx0jckbg-nezha-2.12.3 \
  /nix/store/2qgnybrp73p1mp9583g2q019cq9la21w-nezha-agent-2.12.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/d8kczkcxqmx3q0yqhk4hka3ml5l64y8m-nezha-2.12.3 \
  /nix/store/aif6bkrxx2f4ng70kj1f2fap94drfwyz-nezha-theme-admin-2.12.1 \
  /nix/store/7n9v6n8jdrv47380b8l484hjihcn519k-nezha-agent-2.12.3 \
  /nix/store/c2nyjgd1jg8k020x17n2pklxsf45ba0h-nezha-theme-user-2.7.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/vm2m5cpdypak5lmdrhy57fdnflk0v7bp-nezha-2.12.3 \
  /nix/store/37jx969xic773bn2my7lw0i93hjsdaif-nezha-agent-2.12.3 \
  /nix/store/j4hzqdng2f8d3dmxy1qjzkqg5ir3ccyh-nezha-theme-user-2.7.2 \
  /nix/store/02igc5wcdwi8lrc0j4ai8yvdrk8jaz5j-nezha-theme-admin-2.12.1
```
---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- nezha-agent
- nezha-theme-user
- nezha-theme-admin
- nezha

---
### `aarch64-linux`
:white_check_mark: 4 packages built:

- nezha-agent
- nezha-theme-admin
- nezha-theme-user
- nezha

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- nezha
- nezha-agent
- nezha-theme-admin
- nezha-theme-user
