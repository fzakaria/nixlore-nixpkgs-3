From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scipopt-scip: 10.0.3 -> 10.1.1
Date: Thu, 22 Oct 2026 17:22:46 +0000
Message-ID: <564609.c6346893489@nixpkgs.nixlore.dev>
In-Reply-To: <564609@nixpkgs.nixlore.dev>
References: <564609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564609#issuecomment-6346893489
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022172246.B0z8K_OGgXkSMYq-jSnn3isXk7_CjLqOA--6KwVuy5E@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 564609`
Commit: [`0841100c28e1efed4100fc21edbca6b3ebf3fd85`](https://github.com/NixOS/nixpkgs/commit/0841100c28e1efed4100fc21edbca6b3ebf3fd85) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0841100c28e1efed4100fc21edbca6b3ebf3fd85..pull/564609/head))
Merge: [`c41625bc009dae87e2c9234a2ee2537c573faea9`](https://github.com/NixOS/nixpkgs/commit/c41625bc009dae87e2c9234a2ee2537c573faea9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39772855719/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/njxfipv64d41wlmavz2jharqp6a7lfwa-python3.14-slothy-0.2.2-dist \
  /nix/store/hkrpqqcv8n03kjr8in92dsb4gwr6nc0f-python3.14-slothy-0.2.2 \
  /nix/store/ixlpfnfg0523k1jd4dyc27sng79qwsx3-python3.14-ortools-9.15 \
  /nix/store/fha959xlgkzm4kb7b7q4mjb7128vwids-or-tools-9.15-python \
  /nix/store/zwyjp4j7a7fszji04x7bvlf18g4nvpa0-python3.14-slothy-0.2.2 \
  /nix/store/s8hkavw3ahqlsgv3m1acmcwq1clgr1v9-python3.14-slothy-0.2.2-dist \
  /nix/store/iw20rk0k8cvrsnlsbgam082fq1b1hpaq-scipopt-gcg-4.0.1 \
  /nix/store/vg7brzyfzc0213r27y9plbikpi9jiq0v-scipopt-scip-10.1.0 \
  /nix/store/gkrqzx0iqmz930h7nr62717l5id4rzz8-or-tools-9.15 \
  /nix/store/2i3l4ng8j1npz9nimb7sfsdz1vzqfb47-scipopt-ug-1.0.1 \
  /nix/store/ghhsy31bx8hxkdh5zha22in6x10c5idw-openroad-26Q2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sdjazlayaq0z6ssnpgk50wz0v8y5nh0r-or-tools-9.15-python \
  /nix/store/qsn5kp3g5h6qh0n17d5p6824s7f431cl-python3.14-ortools-9.15 \
  /nix/store/sir4w0jnza4mshgfjxsbi2454nlzc9ag-scipopt-scip-10.1.0 \
  /nix/store/vjzz410p6rs2wr07a8naxffzyw52j9q7-python3.13-slothy-0.2.2 \
  /nix/store/g20yqpgbsy8pkgz5g477z6l1bjdp7lkg-openroad-26Q2 \
  /nix/store/k5ni50gf7hrriq6qqbb3mmd7aj8wxlr5-python3.13-slothy-0.2.2-dist \
  /nix/store/cnnh30qfbzhm6b9b0glwp256iy0bdmn9-python3.14-slothy-0.2.2 \
  /nix/store/5qyjc674dniibj5dwkxsd9kxc9ax8qby-python3.14-slothy-0.2.2-dist \
  /nix/store/8di3hxl1apfa2hnasdarnhxf3bwsw38i-python3.14-slothy-0.2.2 \
  /nix/store/md7mpx1wrvdw2my5mvzpfrjwg0nqc61k-python3.13-ortools-9.15 \
  /nix/store/9gfk0kq3rydbs5dw0xjg5x1gs7xznmzi-python3.14-slothy-0.2.2-dist \
  /nix/store/v23nwkiaqrripdla4lng58n7a0w30hg4-scipopt-gcg-4.0.1 \
  /nix/store/29cf34dy29dhf2a9zb4n0xcmqsif08dq-or-tools-9.15 \
  /nix/store/2sg36g5lwq6rwqyrkfgwpxmnv6ihgq1r-scipopt-ug-1.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zm5apamhivqny27xyc8sgacgi4wds3x1-scipopt-scip-10.1.0 \
  /nix/store/54b6jg4i190djdgrxpg8f4i293lf3wgs-scipopt-ug-1.0.1 \
  /nix/store/814gym5i7ffj0jl0ardi8rh39b9zs6bc-or-tools-9.15-python \
  /nix/store/7r1bx44nkmyglkdynsksc9rxrnrni3q2-scipopt-gcg-4.0.1 \
  /nix/store/az41jndfyh93wbbh8qmncqmjpg7h4g3j-or-tools-9.15
```
---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python313Packages.ortools
- python313Packages.slothy
- librelane

  :white_check_mark: 8 packages built:

- or-tools
- openroad
- python314Packages.ortools
- python314Packages.slothy
- scipopt-scip
- scipopt-gcg
- slothy
- scipopt-ug

---
### `aarch64-linux`

  :x: 1 package failed to build:

- librelane

  :white_check_mark: 10 packages built:

- or-tools
- openroad
- python313Packages.ortools
- python313Packages.slothy
- python314Packages.ortools
- python314Packages.slothy
- scipopt-scip
- scipopt-gcg
- slothy
- scipopt-ug

---
### `aarch64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- openroad
- python313Packages.ortools
- python313Packages.slothy
- python314Packages.ortools
- python314Packages.slothy
- slothy

  :white_check_mark: 4 packages built:

- or-tools
- scipopt-gcg
- scipopt-scip
- scipopt-ug
