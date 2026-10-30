From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: 3.50.3 -> 3.50.4
Date: Fri, 30 Oct 2026 18:16:53 +0000
Message-ID: <567033.c6530216907@nixpkgs.nixlore.dev>
In-Reply-To: <567033@nixpkgs.nixlore.dev>
References: <567033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567033#issuecomment-6530216907
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030181653.pP0ZnxV244ye-G5fymb82weqwPjowSYQwkWM1IKOG5g@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 567033`
Commit: [`b261929c914668774bb7ae4f6d96bd0ca8f99630`](https://github.com/NixOS/nixpkgs/commit/b261929c914668774bb7ae4f6d96bd0ca8f99630) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b261929c914668774bb7ae4f6d96bd0ca8f99630..pull/567033/head))
Merge: [`3048fbc50b8172ff0932ae230abb020c6372899f`](https://github.com/NixOS/nixpkgs/commit/3048fbc50b8172ff0932ae230abb020c6372899f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41103055188/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7i3fydpcblxbmvwmj2jjx6q9m1kdddh0-finamp-1.0.1-beta-debug \
  /nix/store/pnrqm1zf7h004bsz2hlpfqd339m1q8mz-mangayomi-0.9.9 \
  /nix/store/svhxs7jw7a998hjn13ibrw8zzk844fsz-oneanime-1.4.7 \
  /nix/store/1ywkk3j5cd02pn5sfvfy3299li2zvb04-piliplus-2.1.6.2-pubcache \
  /nix/store/55rax62vrjvi5akcbcn296w4w38hfdjj-flutter-wrapped-3.47.8-sdk-links \
  /nix/store/s29pk5l5gzfvc2gssh1cc89vpzdrrmyp-recon-0.13.1-beta-pubcache \
  /nix/store/v48vhqh1p9xmb2bx9aw15khhzw09fnhs-mangayomi-0.9.9-debug \
  /nix/store/jc3h1q49f0ppbw28rb47zpzhdrg8y5nj-finamp-1.0.1-beta \
  /nix/store/fq8xqarrsjhfhipf9mxz6wpq6yn0gjhs-plezy-2.25.0-debug \
  /nix/store/fhs9k6qi8n1frv2aca8kkfkagbppd20l-kazumi-2.3.9-pubcache \
  /nix/store/6y8dx6swidgl0b31laiqwmc165j7jzqw-pana-0.23.19 \
  /nix/store/i1fmw0davzb6jayp42yis5jgm0bg1pjp-plezy-2.25.0 \
  /nix/store/22msncbly7s4r1amrkm37cc3cgnk63s4-nordvpn-6.0.1 \
  /nix/store/an48ydm0qycmk864n1m634wmm0i2sfla-oneanime-1.4.7-pubcache \
  /nix/store/54rsrfylv9550i7hiqhzn5vvm6yx37h0-piliplus-2.1.6.2 \
  /nix/store/sx8vk9vdjm2a4p8lil0vmqwbhw68ybq4-kazumi-2.3.9-debug \
  /nix/store/sgz0ks0jygb7da678sm9dahb82k8qn9z-pana-0.23.19-pubcache \
  /nix/store/pql5iacs3yddnqjml01a1qp6kxg85144-kazumi-2.3.9 \
  /nix/store/dqi2mf34x5273pqdg114fslzjkr6awyr-recon-0.13.1-beta-debug \
  /nix/store/5pqgwwnpzwnsdxrzj0xzdid2g3r07k6n-intiface-central-3.2.2+46-debug \
  /nix/store/58mfwfc8w4ysbbp0b00jprx5yc35c3kl-oneanime-1.4.7-debug \
  /nix/store/lrjg7qzfkxqwqd16d4j988mr85xbx2c2-mangayomi-0.9.9-pubcache \
  /nix/store/kdfxm5l744bjmj74k9hcvmxnv1635x0p-plezy-2.25.0-pubcache \
  /nix/store/b4c1n0hyjc9jv7q2b8xvf4hvy2xcvmf5-intiface-central-3.2.2+46 \
  /nix/store/yf8pdww4933a6g55m2fxa8kj9fjcvjm2-piliplus-2.1.6.2-debug \
  /nix/store/1nfrw0ab59f7fd6rkjvg39b5z6v5gf54-hover-0.47.2 \
  /nix/store/2fyjmi4cb6l0sv9z7qb5935g5sbhsybb-recon-0.13.1-beta \
  /nix/store/8pk6az2jsvcmc336gwxji4ynclkldl54-intiface-central-3.2.2+46-pubcache \
  /nix/store/86bj6g3wvwijf03a6cvwmh8al1hvbypi-finamp-1.0.1-beta-pubcache
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gxd70yg70q5836g4m70lmnzvlwd7dy2c-pana-0.23.19-pubcache \
  /nix/store/1rq23qvnppw0zv5phx533gnm0xmhbbwj-oneanime-1.4.7-debug \
  /nix/store/f98fjmzbg1k9sgpgqaabjrl0hjapwdyd-plezy-2.25.0-pubcache \
  /nix/store/s6pxhly8kvibbpxysjq8aznrrsc0s6rq-piliplus-2.1.6.2-pubcache \
  /nix/store/bfx3z9hc9y26vjffx3p7nw5qpy71q24y-recon-0.13.1-beta-debug \
  /nix/store/ax34h10mc1170adn11i2962q3ycnq2ky-pana-0.23.19 \
  /nix/store/paf8sxvvdv03nqmf3c6vqzgb2qk2v122-intiface-central-3.2.2+46 \
  /nix/store/5sk9rdw2nm9j9453h97ahsjdfsiyffzs-intiface-central-3.2.2+46-pubcache \
  /nix/store/9m8s3iy8nx9jkyj2jax33bb0rdqqi3kz-flutter-wrapped-3.47.8-sdk-links \
  /nix/store/fz5yyiqygqig3y7619imi1mn1i96a8z7-recon-0.13.1-beta \
  /nix/store/8lvhr5d8284sfgxyxkszwa7n2lvjg0yb-kazumi-2.3.9-pubcache \
  /nix/store/33l5ibiyyskqanldxljlpfsx16g0vfvj-mangayomi-0.9.9-debug \
  /nix/store/dp5id3frshyjn12aqvil5zd8bk57wh2b-intiface-central-3.2.2+46-debug \
  /nix/store/g3920nzdilwi97gwcbnld8d8m5vgj3bd-oneanime-1.4.7 \
  /nix/store/5hcwpm7w5im6h115bdnyqw3w953i78jp-kazumi-2.3.9-debug \
  /nix/store/fbcrl60hywi85jnmfwbnlhkvdn0bqs2p-plezy-2.25.0-debug \
  /nix/store/901ba2jxg0d8jsqlazisy7rwjn7fnh8z-kazumi-2.3.9 \
  /nix/store/h4zhmd129hwmm2smb6wfj85clw3amx44-hover-0.47.2 \
  /nix/store/zlafqdjj1jr35q2bicassw3n2pgvm63c-piliplus-2.1.6.2-debug \
  /nix/store/1qdwqifj8i6i8k7blxvjp205l4xzaigl-mangayomi-0.9.9 \
  /nix/store/xs82xv19lv5klykc604ii7pkm7hrm5xg-plezy-2.25.0 \
  /nix/store/04gbjhzn0jc9d7sx1r570pvwg9v1ajn0-mangayomi-0.9.9-pubcache \
  /nix/store/b6xhg7230dl8hxn6ll538gldbm04wbrj-nordvpn-6.0.1 \
  /nix/store/qyhk7c3bpq56b8ij9m7flpw4z8k32k5j-oneanime-1.4.7-pubcache \
  /nix/store/zpibqyghkkj1hhwykfa5l6zlvs1zp85y-piliplus-2.1.6.2 \
  /nix/store/4i0acm4lvkl72a6l7pypk53hfigymhdr-recon-0.13.1-beta-pubcache
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/chi32mkvlkh7x816vxjjzpramba2pgqg-flutter-wrapped-3.47.8-sdk-links \
  /nix/store/a5y02ycdwk029pmzs9lzgk89s1ik0syv-pana-0.23.19-pubcache \
  /nix/store/ir33g04sdi7mz22is5abyqxgqclz0c7r-pana-0.23.19
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- flutter (flutter347, flutterPackages-bin.v3_47, flutterPackages-bin.stable, flutterPackages.stable, flutterPackages.v3_47)
- hover
- intiface-central
- finamp
- kazumi
- mangayomi
- nordvpn
- oneanime
- plezy
- piliplus
- recon
- pana

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- flutter (flutter347)
- hover
- intiface-central
- nordvpn
- oneanime
- kazumi
- mangayomi
- piliplus
- plezy
- pana
- recon

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- flutter (flutter347, flutterPackages-bin.stable, flutterPackages-bin.v3_47, flutterPackages.stable, flutterPackages.v3_47)
- pana
