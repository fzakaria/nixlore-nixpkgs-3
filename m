From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jx: 3.17.80 -> 3.17.155
Date: Fri, 23 Oct 2026 01:35:16 +0000
Message-ID: <560003.c6355265428@nixpkgs.nixlore.dev>
In-Reply-To: <560003@nixpkgs.nixlore.dev>
References: <560003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560003#issuecomment-6355265428
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023013516.SN1fg_TvjU_9Drr9WtyD4fm_7IBSbcL-rj76m_KftzU@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 560003`
Commit: [`105042a6cb38d4bf77210d18afeb4522c82f6950`](https://github.com/NixOS/nixpkgs/commit/105042a6cb38d4bf77210d18afeb4522c82f6950) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/105042a6cb38d4bf77210d18afeb4522c82f6950..pull/560003/head))
Merge: [`073f48b8731dad9a44ddaba48ae3fa0ea661e96d`](https://github.com/NixOS/nixpkgs/commit/073f48b8731dad9a44ddaba48ae3fa0ea661e96d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39884323970/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9xy9ywg8gp94wwknczkmqbvnwzgvjk12-jx-3.17.116
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lfh6x0b81d1aqadanwl4vmm234fqhh67-jx-3.17.116
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jx

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
