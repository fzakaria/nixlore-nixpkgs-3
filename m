From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ultralytics-thop: 2.0.19 -> 2.2.6
Date: Sat, 31 Oct 2026 01:28:26 +0000
Message-ID: <531611.c6537171686@nixpkgs.nixlore.dev>
In-Reply-To: <531611@nixpkgs.nixlore.dev>
References: <531611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531611#issuecomment-6537171686
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031012826.tfkw188MF4s6YC63J3bHgUN-SM1AI4UzN342znSJKiI@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 531611`
Commit: [`c4bcf5a780fd1c02071ece6d21784fce14148fcd`](https://github.com/NixOS/nixpkgs/commit/c4bcf5a780fd1c02071ece6d21784fce14148fcd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c4bcf5a780fd1c02071ece6d21784fce14148fcd..pull/531611/head))
Merge: [`be7edaa4f9227af77ade44fb9169517f2cc3a9e8`](https://github.com/NixOS/nixpkgs/commit/be7edaa4f9227af77ade44fb9169517f2cc3a9e8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41151923846/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/290f3j18rskc3wqmcky4k407462ddyfp-python3.14-ultralytics-thop-2.2.3 \
  /nix/store/bqzfwq228hsclkbj3ahh99mhlxqcgxjg-python3.13-ultralytics-8.4.51-dist \
  /nix/store/4s4dp1r0cj2va47nmac6kxfqq75qhrmw-python3.14-ultralytics-8.4.51-dist \
  /nix/store/kqx9q4inhvrizz7gz6k5ysdm0wi7lwx1-python3.14-ultralytics-8.4.51-dist \
  /nix/store/3xlfhv3xw3r1ab197n5vf0pz37pgav17-python3.14-ultralytics-8.4.51 \
  /nix/store/r0wz7yzdwm52bvqchv979bg2ada1ww1n-python3.13-ultralytics-8.4.51 \
  /nix/store/zd4ln5z300m20pn5if253pglxfrw6mg9-python3.13-ultralytics-thop-2.2.3-dist \
  /nix/store/w2hwglrqcq7cygb1r221pmz4m7n15zbd-python3.13-ultralytics-thop-2.2.3 \
  /nix/store/02fhrdif7fgdhra1svjvii6k5s80fs11-python3.14-ultralytics-8.4.51 \
  /nix/store/6rr2wk84f1izw86mhcfxw2rj4kbmqbvf-python3.14-ultralytics-thop-2.2.3-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lh0wyaqgbfchbdbm1z9k9clrap8rwj22-python3.14-ultralytics-8.4.51-dist \
  /nix/store/28vfcysnc719w1pz3xb7g7m7kx9mkqav-python3.13-ultralytics-8.4.51-dist \
  /nix/store/5jrm3ccgxjfm9vyqg7mhscy04sp4dnf5-python3.13-ultralytics-8.4.51 \
  /nix/store/r03hw375zx04sxk8rxsc334l4vcvzah5-python3.14-ultralytics-thop-2.2.3-dist \
  /nix/store/cnhqncrhgg0g4ng9nybv2v4j6wnw9vzd-python3.14-ultralytics-thop-2.2.3 \
  /nix/store/mxscxrgibpzbiqvb9answs6xqjrz1mxz-python3.13-ultralytics-thop-2.2.3 \
  /nix/store/isn0myrkj8bihca7c7sg6ka32f7jwcd7-python3.13-ultralytics-thop-2.2.3-dist \
  /nix/store/jf4hd9i24i6pikl1hq8v3wlnbrghwpsz-python3.14-ultralytics-8.4.51-dist \
  /nix/store/q9vylc8rmpv6ak6g1syxksmigqmrbs9s-python3.14-ultralytics-8.4.51 \
  /nix/store/r2b0incwrcgk6wy5qcdhjqh2zi8ca958-python3.14-ultralytics-8.4.51
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8lka3g0h7zph82kha8qq325syjgmr9cy-python3.14-ultralytics-8.4.51-dist \
  /nix/store/h4fcsi51m7mdmdr4qivgi821v8v6fk9l-python3.14-ultralytics-8.4.51 \
  /nix/store/8vmi62b6k5ad7npssxmjxiggyfjw92k1-python3.13-ultralytics-8.4.51-dist \
  /nix/store/npr5v39255qdxw5x5rijwzzx5snzc44f-python3.14-ultralytics-8.4.51 \
  /nix/store/bnqy479gnxadsvph31mky9gmxkvnxc34-python3.13-ultralytics-8.4.51 \
  /nix/store/nk41qcj89s9hrm9aa0zcxr91fpxx49gb-python3.13-ultralytics-thop-2.2.3 \
  /nix/store/srwirsd3a8b6kil4ihy2x60ys7nhy3yb-python3.14-ultralytics-thop-2.2.3-dist \
  /nix/store/ab2v4sbkkfbkm1536gpm4ih0nb8b4z5p-python3.14-ultralytics-thop-2.2.3 \
  /nix/store/4b17k98vk6lz2zchq58b8zvj41ky4jbz-python3.14-ultralytics-8.4.51-dist \
  /nix/store/q0nn8ig4mh0gwpqqjaw5f2fif1skza01-python3.13-ultralytics-thop-2.2.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.ultralytics-thop
- python314Packages.ultralytics-thop
- ultralytics
- python314Packages.ultralytics
- python313Packages.ultralytics

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.ultralytics-thop
- python314Packages.ultralytics-thop
- ultralytics
- python314Packages.ultralytics
- python313Packages.ultralytics

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- python313Packages.ultralytics
- python313Packages.ultralytics-thop
- python314Packages.ultralytics
- python314Packages.ultralytics-thop
- ultralytics
