From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xlsx2csv: 0.8.7 -> 0.8.8
Date: Fri, 27 Nov 2026 05:17:42 +0000
Message-ID: <593596.c7210514351@nixpkgs.nixlore.dev>
In-Reply-To: <593596@nixpkgs.nixlore.dev>
References: <593596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593596#issuecomment-7210514351
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127051742.oEvdHM6_-yJR4-ZHL-Qu82A8bzjLLxvA5WlQNmHW-6w@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593596`
Commit: [`10e5e82144f1bf08cc3f90279c9af5cda6e8cd08`](https://github.com/NixOS/nixpkgs/commit/10e5e82144f1bf08cc3f90279c9af5cda6e8cd08) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/10e5e82144f1bf08cc3f90279c9af5cda6e8cd08..pull/593596/head))
Merge: [`228485248e4db43cf9e3471cb6b079621a755bee`](https://github.com/NixOS/nixpkgs/commit/228485248e4db43cf9e3471cb6b079621a755bee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45944304108/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k854myba8xlvp9hrsdbr2rrdmr3gjd3q-rlama-0.1.39 \
  /nix/store/2qhzswh1kw0cm6zxdqs3qd32kcnz3lxs-python3.14-xlsx2csv-0.8.7-dist \
  /nix/store/rv84hjarjijhzcrmiqfyvglj07c9b7qg-python3.14-xlsx2csv-0.8.7-dist \
  /nix/store/aljqm930vziibikj4xja6ydq5wqmsz3s-python3.13-xlsx2csv-0.8.7-dist \
  /nix/store/f8yzlr7v1p44z35qskv6mi4r28z3q9zj-python3.13-xlsx2csv-0.8.7 \
  /nix/store/j1v3pvfglllch3vxmd0rk9j9l5whj3ds-python3.14-xlsx2csv-0.8.7 \
  /nix/store/z90nbxicsmxlrna6ngq15zmg6sf6rrwh-python3.14-xlsx2csv-0.8.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nj71l488bw4myn73m47lv45h5g9an6vf-python3.14-xlsx2csv-0.8.7 \
  /nix/store/n1r2qz6fkyjl109x2ky9wlzwcff04nhd-python3.14-xlsx2csv-0.8.7 \
  /nix/store/zv7ljf5yi1xnwmqpkjygbfcl7k0c71yl-python3.14-xlsx2csv-0.8.7-dist \
  /nix/store/341ilrslj1k6ihd3ihqw1g3mn13pfisv-python3.14-xlsx2csv-0.8.7-dist \
  /nix/store/nxk3nfink9zz0hb4gkm5p2whcvpi9gla-python3.13-xlsx2csv-0.8.7-dist \
  /nix/store/assvgk8ha0a89rm071s4ill2gqh996fr-rlama-0.1.39 \
  /nix/store/a20hhi2n8bp2va9kqf5w9i6kr5w405px-python3.13-xlsx2csv-0.8.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3506bpj86x58y7c77j6gp4whpc76ndn8-python3.14-xlsx2csv-0.8.7 \
  /nix/store/22f7m8sxwqdb1il0525bdhbxibp2nhqk-rlama-0.1.39 \
  /nix/store/c5fsbhjbmd2ll7v59xhacf37vi7vbyib-python3.14-xlsx2csv-0.8.7-dist \
  /nix/store/rp1663v5vrhrpirf19cn27sssc0gq92p-python3.13-xlsx2csv-0.8.7-dist \
  /nix/store/2b598p6zh1mdf1yn2xi4k0lix4crn5lj-python3.14-xlsx2csv-0.8.7-dist \
  /nix/store/kj0d9shlndvkikzvz3b1lk99gacrg178-python3.13-xlsx2csv-0.8.7 \
  /nix/store/vv11ndp2k5s28vfcg9ilnbsy4v66ipvx-python3.14-xlsx2csv-0.8.7
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.xlsx2csv
- xlsx2csv
- python313Packages.xlsx2csv
- rlama

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.xlsx2csv
- xlsx2csv
- python314Packages.xlsx2csv
- rlama

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.xlsx2csv
- python314Packages.xlsx2csv
- rlama
- xlsx2csv
