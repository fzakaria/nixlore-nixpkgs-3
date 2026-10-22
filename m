From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fenics-ufl: 2026.1.0 -> 2026.3.0
Date: Thu, 22 Oct 2026 06:14:26 +0000
Message-ID: <572818.c6334120792@nixpkgs.nixlore.dev>
In-Reply-To: <572818@nixpkgs.nixlore.dev>
References: <572818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572818#issuecomment-6334120792
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022061426.9bjDwkl2yUVrkyd4KDsRI3qOxP9VMdcH2WkJaWVyr0g@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572818`
Commit: [`d95726e12ac68c55712c241ea440b5c13c69b487`](https://github.com/NixOS/nixpkgs/commit/d95726e12ac68c55712c241ea440b5c13c69b487) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d95726e12ac68c55712c241ea440b5c13c69b487..pull/572818/head))
Merge: [`0ea7d05aa1c6ecbb2b251a09ff91478ffc4afbaf`](https://github.com/NixOS/nixpkgs/commit/0ea7d05aa1c6ecbb2b251a09ff91478ffc4afbaf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39448832640/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6g2jgwiqs2hhqhl1c5qjsn87p1d8binq-python3.13-fenics-dolfinx-0.11.0.post0 \
  /nix/store/ilc5yiwbfqh5l374n32gglrqx44iyhrh-python3.14-fenics-ufl-2026.2.0 \
  /nix/store/5c6rzingg93qrbl2vicwblfilzlaw1sv-python3.13-fenics-ffcx-0.11.0-dist \
  /nix/store/chfxi6m3p71i9sbciy2qis2k0g3gv0fc-python3.14-fenics-basix-0.11.0 \
  /nix/store/cld41wn5ajvzwck1sw7fq4w9chq96ivn-python3.14-fenics-dolfinx-0.11.0.post0-dist \
  /nix/store/d6zs8jiswmbwjhlansp9z3qyvv2z28kc-python3.13-fenics-ufl-2026.2.0 \
  /nix/store/c93rlkbbvb3j9rd8mg7ln12cgxxr0j3y-python3.13-fenics-ufl-2026.2.0-dist \
  /nix/store/bkly2x6qnxydiqapv6pb424fm9r5ffpw-python3.13-fenics-ffcx-0.11.0 \
  /nix/store/zan4waj2a1fh83sw589k6kimidi5kzi3-python3.13-fenics-basix-0.11.0-dist \
  /nix/store/9lymh2vqi69qxvan8lnwdmaipqjwbxxh-python3.14-fenics-dolfinx-0.11.0.post0 \
  /nix/store/qzni5ygz5svq708ph79462gqmil9fq59-python3.14-fenics-ffcx-0.11.0 \
  /nix/store/hp1n46985zkxddm23a3ad3bh2gb135wf-python3.14-fenics-ffcx-0.11.0-dist \
  /nix/store/8ihc2305lgd5x9wbb2adfsasv2xl9iii-python3.14-fenics-basix-0.11.0-dist \
  /nix/store/lzbrbb309bzn420vwkrvsy122gw70nc4-dolfinx-0.11.0.post0 \
  /nix/store/bnypdhvck6m0sf8wcai5zavpyaagxqfy-python3.13-fenics-basix-0.11.0 \
  /nix/store/xwml2h3lr6r356sdblk61bzsvc09q1ka-python3.13-fenics-dolfinx-0.11.0.post0-dist \
  /nix/store/27m5zfwxp8fbar2yhkvp77ghqf86wbf4-python3.14-fenics-ufl-2026.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/55zvpmf759l70yilax2zdklqx61d529l-python3.14-fenics-ufl-2026.2.0-dist \
  /nix/store/4vppmhzj8dmqakfi78xxg4vrqlmr5gfs-python3.13-fenics-basix-0.11.0-dist \
  /nix/store/wim5bjn3qvgxnnkc09vg6r94wn2djcpq-python3.14-fenics-dolfinx-0.11.0.post0 \
  /nix/store/aimiwayybn78zisjg2lca5v4y5jm6dgf-python3.13-fenics-dolfinx-0.11.0.post0 \
  /nix/store/7crhk5qwg8pmgnhvihz7cydj8m9wy8n5-python3.13-fenics-dolfinx-0.11.0.post0-dist \
  /nix/store/hvjhhpnzji0kp1rahxz1vmwxs30pn7jc-python3.14-fenics-ufl-2026.2.0 \
  /nix/store/58442fb4ws5h3m461wk68z5xq9xx6rs2-python3.14-fenics-basix-0.11.0-dist \
  /nix/store/gfzmk3qycq7p1kk6sqdvr8n1h1693663-python3.13-fenics-ffcx-0.11.0 \
  /nix/store/li2am81lxmg4vvjhlcknlmy0has8s2pm-python3.14-fenics-ffcx-0.11.0-dist \
  /nix/store/x3pqb5nm7zsn5qpa3yz7yx14gcj3wd66-python3.13-fenics-ufl-2026.2.0 \
  /nix/store/sns2iplardab9hc37i3q5c9ajsp1msy0-python3.13-fenics-ufl-2026.2.0-dist \
  /nix/store/1dapjbiyraki7skki62r1h64klf2nykm-python3.13-fenics-basix-0.11.0 \
  /nix/store/hh4ynjxlz836m3zk8i379asnxprbf8fg-python3.14-fenics-dolfinx-0.11.0.post0-dist \
  /nix/store/pi9q629l6wa24ccx9mxvs5an6pf2jq3m-python3.14-fenics-ffcx-0.11.0 \
  /nix/store/fwlz3iyvm1hbmaywki7gzrkzb6p9dhiz-python3.14-fenics-basix-0.11.0 \
  /nix/store/8ynfy88sjwkqrzaqfidlp5idr973prlx-dolfinx-0.11.0.post0 \
  /nix/store/ldzrnfwrk03sd5yv42cq2v9pqa6iim23-python3.13-fenics-ffcx-0.11.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ya5zs0ljna5ca5ydri7azfhs8b4igzy3-python3.14-fenics-dolfinx-0.11.0.post0 \
  /nix/store/cnp47i4k21lsx42wx3qdw46471im45r1-python3.13-fenics-dolfinx-0.11.0.post0 \
  /nix/store/mb7z213ns0c4711dcrm7p6d1zrx3bj00-python3.13-fenics-ufl-2026.2.0-dist \
  /nix/store/q76ay77w3b3xf3dbkcjbl0vsq85ab5d1-python3.13-fenics-basix-0.11.0-dist \
  /nix/store/llhlwizjyddbac6bb9kwif1ms82wfz23-dolfinx-0.11.0.post0 \
  /nix/store/ak788pxd9yczx0p2yh0plsg34hg8b17h-python3.14-fenics-basix-0.11.0-dist \
  /nix/store/92n7j1qdw5qd94d1w412nrllsbrcrq16-python3.13-fenics-ufl-2026.2.0 \
  /nix/store/ps81jfxz1zskg9h0n3g7yfcbaw6f468d-python3.14-fenics-basix-0.11.0 \
  /nix/store/j9x6md7m5qrwa0akaibsqynvn13wkq1j-python3.13-fenics-dolfinx-0.11.0.post0-dist \
  /nix/store/r023h5rzzs4gyy70y7kbkbvxb07a8j7r-python3.13-fenics-ffcx-0.11.0-dist \
  /nix/store/r880xl1gf40aw6mdnhi18cf59q7pkn0i-python3.13-fenics-basix-0.11.0 \
  /nix/store/jl5018xwl0ckydarj3myi9dcqfmynx8p-python3.14-fenics-ffcx-0.11.0 \
  /nix/store/0snhl4v8k4n8s24fg610cmx3rymbw7gz-python3.14-fenics-dolfinx-0.11.0.post0-dist \
  /nix/store/qfd9kyjig0pqspk0frrjjpx2rjp0s0xq-python3.13-fenics-ffcx-0.11.0 \
  /nix/store/m378rpfkyh6yyibfiwf5v1hj32mhr648-python3.14-fenics-ffcx-0.11.0-dist \
  /nix/store/v8dkydn10w8xhl5a5a08kl65pgdk4cf5-python3.14-fenics-ufl-2026.2.0-dist \
  /nix/store/967dvqfsp90ifra4y9d3wdfxqcrq6w99-python3.14-fenics-ufl-2026.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- python313Packages.fenics-basix
- python313Packages.fenics-ffcx
- python313Packages.fenics-ufl
- python314Packages.fenics-basix
- python314Packages.fenics-dolfinx
- python314Packages.fenics-ffcx
- python314Packages.fenics-ufl
- dolfinx
- python313Packages.fenics-dolfinx

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- python313Packages.fenics-basix
- python313Packages.fenics-ffcx
- python313Packages.fenics-ufl
- python314Packages.fenics-basix
- dolfinx
- python314Packages.fenics-ffcx
- python314Packages.fenics-ufl
- python313Packages.fenics-dolfinx
- python314Packages.fenics-dolfinx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 9 packages built:

- dolfinx
- python313Packages.fenics-basix
- python313Packages.fenics-dolfinx
- python313Packages.fenics-ffcx
- python313Packages.fenics-ufl
- python314Packages.fenics-basix
- python314Packages.fenics-dolfinx
- python314Packages.fenics-ffcx
- python314Packages.fenics-ufl
