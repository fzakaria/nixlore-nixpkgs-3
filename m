From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosvm: 0-unstable-2026-08-03 -> 0-unstable-2026-12-18
Date: Fri, 06 Nov 2026 02:10:43 +0000
Message-ID: <551946.c6674974492@nixpkgs.nixlore.dev>
In-Reply-To: <551946@nixpkgs.nixlore.dev>
References: <551946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551946#issuecomment-6674974492
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261106021043.HSWg1cFKoBftgoNqDouhSokWY-NzKl_Gvj1k9zFmJKs@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 551946`
Commit: [`ad884bf151209a465d4e6677084cc3332d2a6344`](https://github.com/NixOS/nixpkgs/commit/ad884bf151209a465d4e6677084cc3332d2a6344) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ad884bf151209a465d4e6677084cc3332d2a6344..pull/551946/head))
Merge: [`604cd155fc3ab68cea83ecc165b29b9b36c3c665`](https://github.com/NixOS/nixpkgs/commit/604cd155fc3ab68cea83ecc165b29b9b36c3c665)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42147678428/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/62zb29lz3jfig64hq38yzja1r3am8kdi-crosvm-0-unstable-2026-11-05 \
  /nix/store/nn15brnj58xywhzr1hpcqbwm8h6xkjb4-crosvm-0-unstable-2026-11-05-debug
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w9n199dnh59wbyxvyc71fr2f16xs2lqw-crosvm-0-unstable-2026-11-05-debug \
  /nix/store/c7z3aws1m4a9hl1mvbwcgvr7w9xh1850-crosvm-0-unstable-2026-11-05
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- crosvm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- crosvm
