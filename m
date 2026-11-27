From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.berkeleydb: 18.1.18 -> 18.1.21
Date: Fri, 27 Nov 2026 23:09:08 +0000
Message-ID: <594094.c7229912614@nixpkgs.nixlore.dev>
In-Reply-To: <594094@nixpkgs.nixlore.dev>
References: <594094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594094#issuecomment-7229912614
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127230908.OiHGwKQw2CR9G_wgU2h0vDoKNCcCIAfeTuW2W4olVH0@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594094`
Commit: [`8a6b2b01aec8f3542cdbf51b2e039bb221478bd4`](https://github.com/NixOS/nixpkgs/commit/8a6b2b01aec8f3542cdbf51b2e039bb221478bd4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8a6b2b01aec8f3542cdbf51b2e039bb221478bd4..pull/594094/head))
Merge: [`0cf5405b17e9248d33bcfd4b499121b8efb15228`](https://github.com/NixOS/nixpkgs/commit/0cf5405b17e9248d33bcfd4b499121b8efb15228)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46079524960/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0nmbcasg18hfk1n2ific2vx7mj2bqns7-python3.13-pymilter-1.0.6 \
  /nix/store/2bv3kipgff1kskfmsqi77zhf3gksf7h0-python3.14-pymilter-1.0.6-dist \
  /nix/store/8gl48rrpj75r9l3fjg9rlcyla6m3dgrn-gramps-6.0.8-dist \
  /nix/store/9vbq8n4k54wq1hjcg5rq2j461mpgw87c-python3.14-pymilter-1.0.6 \
  /nix/store/hrskk5fh0krk7szjw1csc772j8f53na4-python3.13-berkeleydb-18.1.19-dist \
  /nix/store/ikr4k5lfm4h0mwfqkyk6czpbidy5pkrw-python3.14-berkeleydb-18.1.19-dist \
  /nix/store/3f70s7wpcrlv3g0ydf191hpwp8ikh8q2-spf-engine-3.1.0 \
  /nix/store/4qd58ii1dc9i9k4577x7x3wjgfwhxmgw-python3.13-berkeleydb-18.1.19 \
  /nix/store/mrz0rp14z575q5rm0k1j2il19r79xn4k-exaile-4.2.2 \
  /nix/store/gl19fm0dakn4wgky3vsawwrhqhl4d1rv-python3.14-berkeleydb-18.1.19 \
  /nix/store/xkcfr9j2hybb046p9ygxjflx9j951wh9-gramps-6.0.8 \
  /nix/store/x9yihi690j9xw1rym75h3n2p7h57vvrx-spf-engine-3.1.0-dist \
  /nix/store/7dpp16j5ib445nmfr1bk29y897312zrg-python3.13-pymilter-1.0.6-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s8zgk1v90f1p76n0ygzi6d26q20kyr4g-python3.14-pymilter-1.0.6 \
  /nix/store/s3dn52i3yhjswxi8kbx13vj91h2hln25-spf-engine-3.1.0 \
  /nix/store/ja41lihrppxgl52gmw0mcw9r2pd95s4w-spf-engine-3.1.0-dist \
  /nix/store/z62q2pyllhj9jkcm13s32phi4wwbzq8n-python3.13-berkeleydb-18.1.19-dist \
  /nix/store/94zsn9q8a3i4lszm005imjf7bhwlmqds-python3.14-pymilter-1.0.6-dist \
  /nix/store/zv2ddw52cxxlihazbx3nwyj59w1lpzg5-exaile-4.2.2 \
  /nix/store/q8gqi05gl3rfrjvx6zd7jjyix1svsk0p-gramps-6.0.8 \
  /nix/store/j6fdz53syzd1xjdkxdv2gwyrr8cay932-python3.14-berkeleydb-18.1.19-dist \
  /nix/store/by2fqnw191v6d19kibzs9gk84r529y3j-python3.13-pymilter-1.0.6-dist \
  /nix/store/jabiyj2bjssq7nq31n6vj69hlbinbw81-gramps-6.0.8-dist \
  /nix/store/7c2v3bdr5670c8rhm7q53s45xr5wj8ri-python3.13-berkeleydb-18.1.19 \
  /nix/store/4n6ff3qmxcali5smc9l1wyz47l5wfpfm-python3.13-pymilter-1.0.6 \
  /nix/store/zryfkz3a1hf8jb7yjwy0rz5bj916ihvw-python3.14-berkeleydb-18.1.19
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/54d8ic1z699dwin0wa6sg0lniz3nrxc9-python3.14-pymilter-1.0.6 \
  /nix/store/dnjbqg04gwpr9ybzb04rc3f7lgw8njzh-gramps-6.0.8-dist \
  /nix/store/chz6fqpr1qaxw685amcx6njdq7byhgjc-spf-engine-3.1.0-dist \
  /nix/store/ybsmgym1qnn8q7nn8pbq3bis7c32v7dz-gramps-6.0.8 \
  /nix/store/7kwfjrfczfr9ds0qswr03i1xybfvy5rd-python3.14-berkeleydb-18.1.19-dist \
  /nix/store/zn125lqb71xw9hwgh018xxxz3yscyma4-python3.14-berkeleydb-18.1.19 \
  /nix/store/ldsc69yqi13d0f3k65s9i23ph5s9im0r-python3.14-pymilter-1.0.6-dist \
  /nix/store/905nxfk8nazcxgrnrvd6x3izalzsxq89-python3.13-pymilter-1.0.6-dist \
  /nix/store/wbg24m1v1xr3fjn5n4rqilzncfqm07ck-python3.13-berkeleydb-18.1.19-dist \
  /nix/store/8dnmspn254ln6ac0mdaj6v2p9pcz2a27-python3.13-pymilter-1.0.6 \
  /nix/store/bjplh4z15bxhapv3d2rx93bd68242927-python3.13-berkeleydb-18.1.19 \
  /nix/store/5aj09bci5jqbx77x53v4s7741x9qygrr-spf-engine-3.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.berkeleydb
- python313Packages.pymilter
- python314Packages.berkeleydb
- python314Packages.pymilter
- spf-engine
- gramps
- exaile

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.berkeleydb
- python313Packages.pymilter
- python314Packages.berkeleydb
- python314Packages.pymilter
- spf-engine
- gramps
- exaile

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- gramps
- python313Packages.berkeleydb
- python313Packages.pymilter
- python314Packages.berkeleydb
- python314Packages.pymilter
- spf-engine
