From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.param: 2.4.1 -> 2.6.0
Date: Wed, 11 Nov 2026 15:16:26 +0000
Message-ID: <507857.c6799632358@nixpkgs.nixlore.dev>
In-Reply-To: <507857@nixpkgs.nixlore.dev>
References: <507857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507857#issuecomment-6799632358
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261111151626.0KgYG6jGcFgrgzizC4EXPUksP4yoNk3HLYPd5FPdG4U@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 507857`
Commit: [`2e4f421e44a1a3e242eeca2133ec1d23ab82715f`](https://github.com/NixOS/nixpkgs/commit/2e4f421e44a1a3e242eeca2133ec1d23ab82715f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2e4f421e44a1a3e242eeca2133ec1d23ab82715f..pull/507857/head))
Merge: [`227787bc0159839da4a9db2e14f67b63f9049701`](https://github.com/NixOS/nixpkgs/commit/227787bc0159839da4a9db2e14f67b63f9049701)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43043083530/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sz119w920myn2x9133v6k5m96w9mppiv-python3.14-param-2.5.0b4-dist \
  /nix/store/r16fj0kvc724znpazfpm1vmca5if73zp-python3.13-param-2.5.0b4 \
  /nix/store/wcz17ksdlghfqzxamp7g0787s49gkzrn-python3.14-pyviz-comms-3.0.6-dist \
  /nix/store/kjhw55jfvfmph3l724xjh2sx0xib85y5-python3.13-datashader-0.19.1 \
  /nix/store/4jr8fns6ns6f66lzqhh1v1ykg59f8yg1-python3.14-pyviz-comms-3.0.6 \
  /nix/store/z4qwsf8aj0vq5qb3nhj7a9762mhrqinv-python3.14-colorcet-3.2.1-dist \
  /nix/store/gbgwblf59zk30il5w58577r9yc6a5hp5-python3.13-pyct-0.6.0 \
  /nix/store/1zdapzl89k9lj981jzhbh2z2wrmvf7p0-python3.14-datashader-0.19.1-dist \
  /nix/store/nci2l0cni46l69xcjj4h6f6z3v75kvk1-python3.14-pyct-0.6.0-dist \
  /nix/store/90iw7vmf6fhsrv8g207nlc229vs569b6-python3.13-colorcet-3.2.1-dist \
  /nix/store/pvp51mjg5izg6rnyjy4iya6k8gyrpj7b-python3.14-colorcet-3.2.1 \
  /nix/store/87wcwxvrp662v339bigf9afyivl1h7gy-python3.13-param-2.5.0b4-dist \
  /nix/store/mkpchs3n8laacwjqgsx4zjhaa19akx1j-python3.13-colorcet-3.2.1 \
  /nix/store/2irijhlszf7m8hjbv5z79f4hyac5bsjv-python3.14-datashader-0.19.1 \
  /nix/store/6xxb6cscxgx6rpav6l4hsm0fxkc3mz2s-python3.13-pyviz-comms-3.0.6-dist \
  /nix/store/5y8vk0k54bqc1hwkxl7a2bxmkm2icy87-python3.14-param-2.5.0b4 \
  /nix/store/y8qycd3sd4dgb54ayy36fshxipb9sscj-python3.13-datashader-0.19.1-dist \
  /nix/store/l9hw0fnbcglc50w20l361h4imn47rfj5-python3.13-pyviz-comms-3.0.6 \
  /nix/store/ari3aflz34xqi3s4lnb3yr0x7sxwxd3c-python3.14-pyct-0.6.0 \
  /nix/store/xj6294rvq10yrj1pq8d0pq6b49nbgfs4-python3.13-pyct-0.6.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7f7nzc68ccfi1s79k8hlxgs5392x1gx8-python3.13-pyviz-comms-3.0.6-dist \
  /nix/store/jgbzqrvx3yivypcnmwi2min1vq0b5jd4-python3.14-datashader-0.19.1-dist \
  /nix/store/3v50j2sp7p0xajjv64zhdjqrr57hhv8r-python3.14-datashader-0.19.1 \
  /nix/store/cck3qrdsx6i5db2xwknhgp38blj1zyb1-python3.13-datashader-0.19.1 \
  /nix/store/swz5ifszdiin0vykdzfdkifp74xim9z1-python3.13-pyct-0.6.0-dist \
  /nix/store/0vjhwy9hkhyx1c2ahmv52rh4pccbav9q-python3.13-param-2.5.0b4 \
  /nix/store/c465dvma2207rdslpnjffl3v88vj7kip-python3.13-param-2.5.0b4-dist \
  /nix/store/ip85k72dbxnmccyljj8wbvibzvq6mkdn-python3.14-param-2.5.0b4 \
  /nix/store/0hf2lgk5k4c6zh10hi4ikyr7n22fsfls-python3.13-pyct-0.6.0 \
  /nix/store/a5myk811hwp6228y4hq43cj3h4rvqwj5-python3.14-pyviz-comms-3.0.6 \
  /nix/store/shslb9w5fz5kjnmyhwzvibav399lnbrq-python3.13-colorcet-3.2.1-dist \
  /nix/store/h93awpq0dpdkww7h5icl998k45z5rjc3-python3.14-colorcet-3.2.1 \
  /nix/store/3b7gdmp7yp2hgfb886g837fl7j027jsj-python3.14-pyct-0.6.0-dist \
  /nix/store/k7wr2vylv48qv8y0625w9z1abddwxika-python3.13-datashader-0.19.1-dist \
  /nix/store/br464n2ynjwll26rmrcqw5znz2mqsf3w-python3.14-pyviz-comms-3.0.6-dist \
  /nix/store/zsngk3alh3515k5z5d7i0khfgxny7pgj-python3.14-colorcet-3.2.1-dist \
  /nix/store/j3497a7w81nydass0xxbq9q1x3rkg67l-python3.14-param-2.5.0b4-dist \
  /nix/store/v9ybhb91mfiyg41pskq3w00gbfgk68bh-python3.13-colorcet-3.2.1 \
  /nix/store/rjsn0c33qs8iyppr1zhbj2011fcsmvx2-python3.13-pyviz-comms-3.0.6 \
  /nix/store/0ba0b6f1jijs7ghwxlk80jvxxpl0hx8c-python3.14-pyct-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2d0zycrl5488zlzahbcpw7avj9msdfpx-python3.14-datashader-0.19.1 \
  /nix/store/9xi18mh76rrz561iw4da8apw2g3jph4z-python3.14-pyviz-comms-3.0.6-dist \
  /nix/store/yip6czs65qlr9njd59bqiavyq7rnj4cw-python3.14-colorcet-3.2.1 \
  /nix/store/k6hgisdhp3c8p5x1qzygx8bvrb8mz718-python3.14-pyct-0.6.0-dist \
  /nix/store/pdgbnlfpx3b1svbg4g8dhv3986sqz4rs-python3.13-datashader-0.19.1-dist \
  /nix/store/hgpv4pq1bki70dhrzipm3apdm9s9jfy8-python3.13-pyct-0.6.0-dist \
  /nix/store/yvanjxjl4266b26br481lfr3gr2b0plp-python3.13-pyct-0.6.0 \
  /nix/store/xmnnb9g77z3axc9ynpldabi4r5915hsh-python3.13-param-2.5.0b4-dist \
  /nix/store/7apfyl8m6amql3sjmygj1kglfgy8hp1s-python3.14-param-2.5.0b4 \
  /nix/store/7nhy6cpm9mkrasyp0xgg7bjnbvqwiz6f-python3.13-pyviz-comms-3.0.6-dist \
  /nix/store/wv91gdvdwcagknydd86k8jswx46h560p-python3.13-datashader-0.19.1 \
  /nix/store/mj6ccm07525qx49zb9fpsyldwj2fjh0k-python3.14-datashader-0.19.1-dist \
  /nix/store/8kng5h9lpbnx1b3f0s9dsyas3l4yfadw-python3.14-pyviz-comms-3.0.6 \
  /nix/store/npz9irshg1ssx1q700c83x1wix2gkgpz-python3.13-colorcet-3.2.1 \
  /nix/store/zgfx7gqi5wp1vhqzl9kd87yw22fa5k61-python3.13-param-2.5.0b4 \
  /nix/store/a9jlijm9sw02c11j81fmg48b9dwbh1kx-python3.13-pyviz-comms-3.0.6 \
  /nix/store/dr3q2hxlbvsdsqf7zkqngpaql7gz593r-python3.14-colorcet-3.2.1-dist \
  /nix/store/6sycqphk82mrhwad1wnmvsmvz0r1gfz3-python3.13-colorcet-3.2.1-dist \
  /nix/store/76g83bpx768ma0y2l564q7mlkqz425ij-python3.14-pyct-0.6.0 \
  /nix/store/7jysbs9xncvvxmhyagc5fapbnpn9ii17-python3.14-param-2.5.0b4-dist
```
---
### `x86_64-linux`

  :x: 12 packages failed to build:

- python313Packages.holoviews
- python313Packages.msticpy
- python313Packages.nbsmoke
- python313Packages.panel
- python313Packages.hvplot
- python313Packages.intake
- python314Packages.holoviews
- python314Packages.hvplot
- python314Packages.nbsmoke
- python314Packages.panel
- python314Packages.intake
- python314Packages.msticpy

  :white_check_mark: 10 packages built:

- python313Packages.colorcet
- python313Packages.datashader
- python313Packages.param
- python313Packages.pyct
- python313Packages.pyviz-comms
- python314Packages.colorcet
- python314Packages.datashader
- python314Packages.param
- python314Packages.pyct
- python314Packages.pyviz-comms

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- python313Packages.holoviews
- python313Packages.msticpy
- python313Packages.nbsmoke
- python313Packages.panel
- python313Packages.hvplot
- python313Packages.intake
- python314Packages.holoviews
- python314Packages.hvplot
- python314Packages.nbsmoke
- python314Packages.panel
- python314Packages.intake
- python314Packages.msticpy

  :white_check_mark: 10 packages built:

- python313Packages.colorcet
- python313Packages.datashader
- python313Packages.param
- python313Packages.pyct
- python313Packages.pyviz-comms
- python314Packages.colorcet
- python314Packages.datashader
- python314Packages.param
- python314Packages.pyct
- python314Packages.pyviz-comms

---
### `aarch64-darwin` (sandbox = true)

  :x: 12 packages failed to build:

- python313Packages.holoviews
- python313Packages.hvplot
- python313Packages.intake
- python313Packages.msticpy
- python313Packages.nbsmoke
- python313Packages.panel
- python314Packages.holoviews
- python314Packages.hvplot
- python314Packages.intake
- python314Packages.msticpy
- python314Packages.nbsmoke
- python314Packages.panel

  :white_check_mark: 10 packages built:

- python313Packages.colorcet
- python313Packages.datashader
- python313Packages.param
- python313Packages.pyct
- python313Packages.pyviz-comms
- python314Packages.colorcet
- python314Packages.datashader
- python314Packages.param
- python314Packages.pyct
- python314Packages.pyviz-comms
