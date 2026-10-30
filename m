From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jose: 14 -> 16
Date: Fri, 30 Oct 2026 17:03:50 +0000
Message-ID: <529473.c6528579499@nixpkgs.nixlore.dev>
In-Reply-To: <529473@nixpkgs.nixlore.dev>
References: <529473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529473#issuecomment-6528579499
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030170350.t17zTKsE4F4OoVnhMIDWOcZrlMNH7_ONrSqvRZQFv-M@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 529473 --eval local`
Commit: [`6187f527f5d6e8d46f417db70ef98bfa5f76355b`](https://github.com/NixOS/nixpkgs/commit/6187f527f5d6e8d46f417db70ef98bfa5f76355b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6187f527f5d6e8d46f417db70ef98bfa5f76355b..pull/529473/head))
Merge: [`5539c2aaa7b045f890f579fa9affd557f3ae7708`](https://github.com/NixOS/nixpkgs/commit/5539c2aaa7b045f890f579fa9affd557f3ae7708)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41093854069/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sy8ji3kin7xzsc54814s7j5qjjqpnzlb-autofs-5.1.9 \
  /nix/store/3mh3vwd1k0npcja5zls2vhrxw16xv3g4-clevis-22-man \
  /nix/store/41iwsq807p9qs3r8mk5ryjvwas1fdyk9-tang-15-man \
  /nix/store/g2w6cs5xcmanz3h1dg633g2q45ywfbj4-sssd-2.13.1-dev \
  /nix/store/17myb71lqh3l005xl95257hyrlzma7ys-python3.13-sss-2.13.1 \
  /nix/store/9pcv20cqb35yhpy2n8pyh8i4sh0027f4-sssd-2.13.1-man \
  /nix/store/8shzzsi0rawvmmwmx95ng3nr5ysb71j6-python3.14-sss-2.13.1 \
  /nix/store/vzn4917dr86mlg93dp4b1q99pzllcj3g-jose-15-dev \
  /nix/store/1ivmspvw1k4lv2vv09mwfw09n90yy0yw-sssd-2.13.1-debug \
  /nix/store/77694p4znxiw8l5mz7jx5l3yy7kmr3sx-jose-15 \
  /nix/store/79gwhnwpnq7hkvxxl819aavjbavq5jaw-clevis-22 \
  /nix/store/hdma5sc6v2l3vc1j4fir8fw27sr6j5sg-freeipa-4.13.1 \
  /nix/store/n1rqnkhdnl6f8lmaf4nckl8fwr6vqbr9-tang-15 \
  /nix/store/s459vsngc5c404czmzrkz1dr329pxyli-jose-15-man \
  /nix/store/xkyvdin1gznsaj49pi1200vi7rdzagb8-sssd-2.13.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5ga119120p9z61qfa45ij2j3lmq42ckj-freeipa-4.13.1 \
  /nix/store/v4lkkhrwbap6p3bmijy2cwckjniwm2yp-python3.14-sss-2.13.1 \
  /nix/store/80lbjx4w2z6g750v166apldfhpnzvsg2-python3.13-sss-2.13.1 \
  /nix/store/1pgxv53avrcbkp157r3l8ldrxll1fphq-clevis-22-man \
  /nix/store/65nwkprms8vr48snb05pzmhx2m8n7ksj-tang-15 \
  /nix/store/yiv8s2fi1hxdryn982jrs1r16pbbylgm-tang-15-man \
  /nix/store/xwfhsr8gmj6bbgndbmi6pcscvijjw6wc-jose-15 \
  /nix/store/n3nvgcninczckkrdjycb33zwiw072b82-sssd-2.13.1 \
  /nix/store/7kcmdckvrhaswk0bizgl5rici8ln6ix8-clevis-22 \
  /nix/store/vh1pi8hjkbgyw12yh8qdcgdn5m2h2x06-sssd-2.13.1-dev \
  /nix/store/qbs7z3pbgbhyywnrwiq3vlqj1d7455w4-sssd-2.13.1-man \
  /nix/store/ck6313kvrr7zk43byjphiywx2xl1xmnr-jose-15-man \
  /nix/store/7l0p2bh6pin6vywlycwzmc96086j7rrl-jose-15-dev \
  /nix/store/mchpl3pqvmc7kybmfpswd438xyffxxik-autofs-5.1.9 \
  /nix/store/5mfwx4znacj31fgp7zw2ql8sk89v9q75-sssd-2.13.1-debug
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- autofs5
- jose
- python313Packages.sss
- python314Packages.sss
- sssd
- freeipa
- tang
- clevis

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- autofs5
- jose
- python313Packages.sss
- python314Packages.sss
- sssd
- freeipa
- tang
- clevis
