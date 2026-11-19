From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tun2proxy: 0.8.6 -> 0.8.10
Date: Thu, 19 Nov 2026 01:23:20 +0000
Message-ID: <585364.c6996758585@nixpkgs.nixlore.dev>
In-Reply-To: <585364@nixpkgs.nixlore.dev>
References: <585364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585364#issuecomment-6996758585
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119012320.HXyaAVSQrrBwommbZptJvYmgNXrI46DfT3KjEXi2xvI@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585364`
Commit: [`e1e441cb61af729656901745190a247b1dbf8b38`](https://github.com/NixOS/nixpkgs/commit/e1e441cb61af729656901745190a247b1dbf8b38) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e1e441cb61af729656901745190a247b1dbf8b38..pull/585364/head))
Merge: [`edbff0866b890ed256b5913f9c13a29e3019d425`](https://github.com/NixOS/nixpkgs/commit/edbff0866b890ed256b5913f9c13a29e3019d425)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44433848734/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9jgx12j4aqgq8jvb3708bx183zjldcx0-tun2proxy-0.8.7-lib \
  /nix/store/xnzfp7pknqd7q9nqzym7z3a18d2iacrc-tun2proxy-0.8.7 \
  /nix/store/096n93hm6parkylpm2x893x2b0jbx0mr-tun2proxy-0.8.7-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mpyck1ar27gpih78c99afg0531r2c1hz-tun2proxy-0.8.7 \
  /nix/store/l83x5dd73100kyxf80zd20gdwl6xv3jn-tun2proxy-0.8.7-lib \
  /nix/store/nk9kb2ii1ljsxjx08zdpa0avf4ab98nj-tun2proxy-0.8.7-dev
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tun2proxy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tun2proxy

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- tun2proxy
