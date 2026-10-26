From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsolv: 0.7.39 -> 0.7.42
Date: Mon, 26 Oct 2026 04:47:01 +0000
Message-ID: <569293.c6408458230@nixpkgs.nixlore.dev>
In-Reply-To: <569293@nixpkgs.nixlore.dev>
References: <569293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569293#issuecomment-6408458230
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261026044701.OS9YD7jxi5SGq8of9wUlLy5-OFYEn7-mky5g8EI92BM@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 569293`
Commit: [`d456e280c7112d4bca879b47b101313a686b9fb9`](https://github.com/NixOS/nixpkgs/commit/d456e280c7112d4bca879b47b101313a686b9fb9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d456e280c7112d4bca879b47b101313a686b9fb9..pull/569293/head))
Merge: [`355e6c753fbb671024f679419ac575818a3a2f2b`](https://github.com/NixOS/nixpkgs/commit/355e6c753fbb671024f679419ac575818a3a2f2b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40267546253/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gs00wlmb5i8k2hkrrgnmrnajnifch0iq-python3.14-dnf4-4.24.0 \
  /nix/store/c4sfqp8g23jag3adzdad9mgq411cb2m6-rpm-ostree-2026.1-dev \
  /nix/store/wmkxlhi2n9a1liqzzkwdzqxf6zhk66db-python3.13-dnf4-4.24.0-py \
  /nix/store/fx77j6xgkcz42m9k2qw987q666cwapbd-python3.13-dnf-plugins-core-4.10.1 \
  /nix/store/0rr7ps6lp1m4w1h4zqvwpz6l9kax03fa-libdnf-0.76.0 \
  /nix/store/5q9q7sblv4pcg2gwr5hxb9l6qnx3vjgp-dnf4-4.24.0-man \
  /nix/store/pbr4cpf67m3bdq7z7wbprmfvl5z8hib0-dnf4-4.24.0-py \
  /nix/store/zwcvb19ibkcyqylp56dlvnhm18indck3-python3.13-conda-libmamba-solver-26.4.2-dist \
  /nix/store/6r5scanj57cjjyrd4898v46n4azb0d0z-microdnf-3.10.1 \
  /nix/store/mkbwdl8vrc91ip9kj25qszwx27pbw2x0-dnf5-5.4.6.0 \
  /nix/store/jzakmk71ppichwrhcvb2r4qplds2wfws-python3.14-conda-libmamba-solver-26.4.2-dist \
  /nix/store/mi7vjs85y0bv0yd32yimwr81fpksr7nz-python3.13-libmambapy-2.9.0-dist \
  /nix/store/7kzni9jsi369w6k4br81hwaibx0sv7ca-libdnf-0.76.0-py \
  /nix/store/2mcj2xc2lx57n7gkyx6vwmfqik1a7ssx-python3.14-conda-26.5.2 \
  /nix/store/52rlrv4jaya91gvi8y5kpz9a7ds5aiy1-libsolv-0.7.41 \
  /nix/store/fgvn3vbi57c7p73ixarpk6p17kgl4x6g-python3.13-conda-26.5.2 \
  /nix/store/nw97z06xnhzhrszn1bax221xgzjal7hv-libdnf-0.76.0-py \
  /nix/store/3bdjr3819fni33bzm8xk28i5jkcyr3mm-rpm-ostree-2026.1-man \
  /nix/store/23b5j3rifz3iv6ji5ah0qdangn3jy9fs-libmamba-2.9.0 \
  /nix/store/zd9j7frl73wmr96qh7hjw5d9zyn82l69-python3.14-conda-libmamba-solver-26.4.2 \
  /nix/store/pji9vadxg37crnr889a12x22bg8kbgd9-python3.14-conda-26.5.2-dist \
  /nix/store/dsmy8f823z5prdgmmr91k8c2wzks0lqy-rpm-ostree-2026.1 \
  /nix/store/hgzm4v1yxkhq6snfm3rg2pd544ds69jf-dnf4-4.24.0 \
  /nix/store/ck1hc1y7rh5vgy00d9rvfv0n3wqi9s1h-python3.14-libmambapy-2.9.0-dist \
  /nix/store/cylj1axmx9f80k6hbaf27w7kkfb5kmwj-micromamba-2.9.0 \
  /nix/store/lmd0wjq4kivhgl3imxvj7060vansnjw4-rpm-ostree-2026.1-devdoc \
  /nix/store/25r83h9qaxp0k9pdimnbnp4pyp4n9dnc-python3.14-dnf-plugins-core-4.10.1-man \
  /nix/store/h5nnpmji3bgpf55w36zp7wrqy50sbp87-libdnf-0.76.0-dev \
  /nix/store/5njax69biy11qwy3ikj3vcki8j658bll-python3.13-conda-libmamba-solver-26.4.2 \
  /nix/store/pam48f7h8h76ma0w50a97knd20b25d80-libdnf-0.76.0-dev \
  /nix/store/pnzcgq0mrgd2dss6zmyigjk5a5c1p8h7-mamba-cpp-2.9.0 \
  /nix/store/pprnn9v374zykk7390842mkwl9606ci2-python3.14-libmambapy-2.9.0 \
  /nix/store/kmxm9449vf7ngy58gqw80bg3grl6rrma-python3.14-dnf4-4.24.0-man \
  /nix/store/g3a5vbr27xm6wn48p3xpbqs9j63hlm39-dnf5-5.4.6.0-man \
  /nix/store/z4n6dvrhskcfxgy6mrwm4ng0vvxpqy7y-python3.13-dnf4-4.24.0-man \
  /nix/store/a9my2yklw3yyxa9xjrwac5v9m95zfxsz-python3.13-conda-26.5.2-dist \
  /nix/store/0nqbkxnd17x01qnd2p5c8mfnpkhil4yf-python3.13-dnf-plugins-core-4.10.1-man \
  /nix/store/86s5cp7c9z0z8ix5jyiw80xs9xwr2cp9-python3.13-libmambapy-2.9.0 \
  /nix/store/knavsmchx0j7r4qlmmlp7319l887vq2w-python3.13-dnf4-4.24.0 \
  /nix/store/60kwkl1njl44mljvqyhk3if44fbkzyvj-tdnf-3.5.9 \
  /nix/store/fv7sf24saaksv6a5f3psmnh3y8kl0qww-libdnf-0.76.0 \
  /nix/store/4qmks1dc934vkjsfh0nkznzmxlyl7gyg-python3.14-dnf-plugins-core-4.10.1 \
  /nix/store/qxd24fy76g8wac1aqz4wh4rs57zdyxi6-python3.14-dnf4-4.24.0-py
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2jq97aj77ycmpwgji35a3s0cwnbc75ja-libdnf-0.76.0 \
  /nix/store/9k9c6bjz24b1xf6yvs55rq9lznkwc05r-python3.13-conda-26.5.2 \
  /nix/store/8zwp9p87fyn0s2sjzs12mvdkz51vhpav-python3.13-conda-26.5.2-dist \
  /nix/store/k15sad4sjq48f2lx0gvv1p59whki3i59-mamba-cpp-2.9.0 \
  /nix/store/q8dnqa74cvzn6v0mvw2r610gmk8kb63z-python3.14-dnf-plugins-core-4.10.1 \
  /nix/store/bnsyvpdzbvxl22gpnigk3dva6ci1jnq0-python3.13-libmambapy-2.9.0 \
  /nix/store/w6chag2sanmg2mmn1v79h4g9ywqajrcd-rpm-ostree-2026.1-man \
  /nix/store/zpsacf2gxnmj7603yzmqn84a8pwdf4dq-rpm-ostree-2026.1-dev \
  /nix/store/19m8jr3qpgc2m6mh6bni2295h888005b-libsolv-0.7.41 \
  /nix/store/04m63xnjqc86d9nirdynpa4m3m76ij1k-microdnf-3.10.1 \
  /nix/store/9v15148yrw4amz40lm44fnkakrrq4wp8-libdnf-0.76.0-py \
  /nix/store/aikm8mpm9zglzmf1p2kyihn5m47dv2cv-rpm-ostree-2026.1 \
  /nix/store/fcyb1zqwxr3gssxs1pqsqqamamr2xiby-python3.13-dnf4-4.24.0 \
  /nix/store/6fwhylbx3rslzja5f6dqavx0jiacl0lv-python3.14-dnf4-4.24.0-py \
  /nix/store/b8hy9mjqq44nlckwh68rx7pnxv60b38j-python3.13-dnf-plugins-core-4.10.1-man \
  /nix/store/bjd00hr9bbf4c28zv31wb54gk9kzjxp9-micromamba-2.9.0 \
  /nix/store/0p9ky7p2xyrgnlyyzqyb9z7pnykfkxnv-python3.13-dnf4-4.24.0-py \
  /nix/store/mw0g004xnl49ixnxrnyhx8ilnv7hd8rn-python3.13-libmambapy-2.9.0-dist \
  /nix/store/fdfb84pha9lv7h8hgqmf8ghdchmhc684-python3.14-dnf-plugins-core-4.10.1-man \
  /nix/store/kypx5c4a23yf629d0j4q28hny4fgshpm-python3.14-conda-libmamba-solver-26.4.2-dist \
  /nix/store/bgpz321rz48lxd7z27351acb8dcfkv28-rpm-ostree-2026.1-devdoc \
  /nix/store/5sdn9w6gpfa5wfx6dcbb36pmpkcla4fc-libdnf-0.76.0-dev \
  /nix/store/cz39z6kl9f87w27qr12pzfb85h97574g-libdnf-0.76.0-py \
  /nix/store/nbla49b85i9j8370lglsg64fdmjhrc36-python3.14-conda-libmamba-solver-26.4.2 \
  /nix/store/lj2c8ggqpgkx7ivnqragxydra50rfjln-libmamba-2.9.0 \
  /nix/store/i0g3g11p59qfpypq215f9r99lfizmk3q-libdnf-0.76.0-dev \
  /nix/store/vdmzywwbwxwrwjywz7lx5g0v83nyjrna-python3.13-dnf-plugins-core-4.10.1 \
  /nix/store/mh31c19i3v6zkv9pn47zvpig17cm7wkd-python3.14-conda-26.5.2-dist \
  /nix/store/n8wl7nd2j91xxcac7xr78m5acjg8j10a-python3.13-dnf4-4.24.0-man \
  /nix/store/nnpkk9mikm5g0ahc596mr3g6ppmjnd0a-dnf5-5.4.6.0 \
  /nix/store/pz857ml71aw0jl823khjk9899bj1d10r-python3.13-conda-libmamba-solver-26.4.2-dist \
  /nix/store/022ipm56313vm5xybrixycs2jrbfyiqj-python3.14-dnf4-4.24.0-man \
  /nix/store/grl794vxznvap4in8cdqb7xmwqkk2m67-python3.14-conda-26.5.2 \
  /nix/store/bfs2689qnc954399aig8yz7idhrcdsic-dnf4-4.24.0 \
  /nix/store/kmcbzi496ia90v1nfyi71d6m6xpdf2yw-tdnf-3.5.9 \
  /nix/store/n448qj5kybyd2f41yx7mw1kb4yzs3lvg-dnf4-4.24.0-py \
  /nix/store/f75k7x2f4z5nsx37djr0mh00g5a55j3k-dnf5-5.4.6.0-man \
  /nix/store/vmrz98k4jxpksjljdkz7h4hprka0lfl5-python3.14-libmambapy-2.9.0 \
  /nix/store/pybmp78vqxxmq0msc5ml4kk4cqigyz7j-python3.13-conda-libmamba-solver-26.4.2 \
  /nix/store/8hh652wlmqbza1sgsmr1sh6ya7zmx0sh-python3.14-libmambapy-2.9.0-dist \
  /nix/store/p2zfa5zplflv49ajyah1bhg9fn7qsm3d-python3.14-dnf4-4.24.0 \
  /nix/store/35115chrgmggi7rvr3iv6agqvc6p8bw5-libdnf-0.76.0 \
  /nix/store/dh6ym1irj2673yxsb6qji1lppck7fjbn-dnf4-4.24.0-man
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y4a844y02lld6crlgslry4pjbqwzra1x-fido2-manage-0-unstable-2025-06-06 \
  /nix/store/wv07l0wqk6gs43kpzf57fgacg0knggh9-python3.13-conda-26.5.2-dist \
  /nix/store/fh75hdvzkx2r483jqgv0vh5gjfdf2rhy-python3.14-conda-libmamba-solver-26.4.2-dist \
  /nix/store/2mq9lybyyyxq2rwf0pifk7ccbpf6rvqn-python3.14-libmambapy-2.9.0 \
  /nix/store/sa823gm8mq6gh3d0a6dq2hxcypk5qzdj-python3.14-conda-26.5.2 \
  /nix/store/smj7dj8j7b8cr89ivrin32yh5ciw02b6-python3.14-libmambapy-2.9.0-dist \
  /nix/store/pxhqyaap3bla6a16hpg0nyfqcbcyc0z5-libmamba-2.9.0 \
  /nix/store/8rz63qm7g10r20nyjf5c3i9hhn2f8xgz-micromamba-2.9.0 \
  /nix/store/fqqi6m1y2p206k395l1z37snvnlvdbj4-libsolv-0.7.41 \
  /nix/store/ygq5lalg2qcyfl41bkcra4qzyllrqaqk-python3.13-libmambapy-2.9.0 \
  /nix/store/v1ayiwj421g0mavjwjasvkhg4w62n9km-python3.14-conda-26.5.2-dist \
  /nix/store/asfqy0xdrz71z1kpscdg33akdblfy23v-python3.13-conda-26.5.2 \
  /nix/store/czk9a4sn4y6n95q1478xgw9wa2pv55z5-python3.14-conda-libmamba-solver-26.4.2 \
  /nix/store/lgrpj2gclljjp08cl1d1y1l205f66xgx-python3.13-conda-libmamba-solver-26.4.2-dist \
  /nix/store/lq7nalzm3dl8dk4fqjp3x2xj4xxv43l4-python3.13-libmambapy-2.9.0-dist \
  /nix/store/9jqc7c6jzlb6i2nh2h6lbanx37ksh7kl-mamba-cpp-2.9.0 \
  /nix/store/563ipi9ns8zkqs0ikbb8isc2yr4yzyf6-python3.13-conda-libmamba-solver-26.4.2
```
---
### `x86_64-linux`

  :white_check_mark: 21 packages built:

- dnf-plugins-core (python314Packages.dnf-plugins-core)
- libdnf (python314Packages.libdnf)
- dnf4
- libsolv
- libmamba
- mamba-cpp
- micromamba
- dnf5
- microdnf
- python313Packages.dnf-plugins-core
- python313Packages.dnf4
- python313Packages.libdnf
- python313Packages.libmambapy
- python313Packages.conda-libmamba-solver
- python314Packages.conda-libmamba-solver
- python314Packages.dnf4
- python314Packages.libmambapy
- rpm-ostree
- tdnf
- python314Packages.conda
- python313Packages.conda

---
### `aarch64-linux`

  :white_check_mark: 21 packages built:

- dnf5
- libdnf (python314Packages.libdnf)
- libmamba
- libsolv
- mamba-cpp
- dnf-plugins-core (python314Packages.dnf-plugins-core)
- dnf4
- micromamba
- microdnf
- python313Packages.conda-libmamba-solver
- python313Packages.dnf4
- python313Packages.libdnf
- python313Packages.libmambapy
- python313Packages.dnf-plugins-core
- python314Packages.conda-libmamba-solver
- python314Packages.dnf4
- python314Packages.libmambapy
- rpm-ostree
- tdnf
- python314Packages.conda
- python313Packages.conda

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 11 packages built:

- fido2-manage
- libmamba
- libsolv
- mamba-cpp
- micromamba
- python313Packages.conda
- python313Packages.conda-libmamba-solver
- python313Packages.libmambapy
- python314Packages.conda
- python314Packages.conda-libmamba-solver
- python314Packages.libmambapy
