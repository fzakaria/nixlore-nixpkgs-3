From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra-html5: 17.1 -> 22.2
Date: Fri, 30 Oct 2026 20:05:03 +0000
Message-ID: <455214.c6532396597@nixpkgs.nixlore.dev>
In-Reply-To: <455214@nixpkgs.nixlore.dev>
References: <455214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455214#issuecomment-6532396597
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030200503.4MMfiyEJ-y8P4dP0auYcHi3RwVWkpHAvmsA1XSoME1M@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 455214 --eval local`
Commit: [`1f4e90d90a9b66e09e74a31b63b781dfed9ce408`](https://github.com/NixOS/nixpkgs/commit/1f4e90d90a9b66e09e74a31b63b781dfed9ce408) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f4e90d90a9b66e09e74a31b63b781dfed9ce408..pull/455214/head))
Merge: [`5c6191954dfe1a6fd3fcdeea7beb55b9fdebe67f`](https://github.com/NixOS/nixpkgs/commit/5c6191954dfe1a6fd3fcdeea7beb55b9fdebe67f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41118445567/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xlrp05m9q0n1nml5rwhyc9d819d1sm84-xpra-6.5.4 \
  /nix/store/lpg436sjx2d9szyr6iirg2fjp6lwsn58-xpra-6.5.4 \
  /nix/store/3gqaj0yif15jzqq6b31wl3zmwd9q8fb0-xpra-html5-21 \
  /nix/store/pia0ckcflyaz810r70j1sv9jbflkwkvj-xpra-6.5.4-dist \
  /nix/store/8jk1lrj9x0n16wdssrkplbzdi4hmfaxi-x11docker-7.8.0 \
  /nix/store/dqk0llp25136b0qc54lph2a9h3an825m-xpra-6.5.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c208xb2arw05grlh969r8lmf9mycswbj-xpra-html5-21 \
  /nix/store/n3gn3a07makbz7ka44n0n8rg20h6lllm-xpra-6.5.4 \
  /nix/store/0yq8i0dmxpnf106cdiww28z4v5rpd9fs-x11docker-7.8.0 \
  /nix/store/4xfqn8bm13rxnfiqwnfpmb6yy2sdw97i-xpra-6.5.4 \
  /nix/store/aq036cfhc5mb2qhgfkp8fiswybarwfjz-xpra-6.5.4-dist \
  /nix/store/1gvmsffkk4qniaa1zgj85ihrl9p544jl-xpra-6.5.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- xpra-html5
- xpra
- x11docker
- xpraWithNvenc

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- xpra-html5
- xpra
- xpraWithNvenc
- x11docker
