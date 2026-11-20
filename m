From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uclibc-ng: 1.0.59 -> 1.0.61
Date: Fri, 20 Nov 2026 21:18:23 +0000
Message-ID: <590164.c7050860359@nixpkgs.nixlore.dev>
In-Reply-To: <590164@nixpkgs.nixlore.dev>
References: <590164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590164#issuecomment-7050860359
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120211823.4fOnzUeRQtCArHfMukk6UuZ8I4Dim0zqRrmN9aCq-mE@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590164`
Commit: [`5b31dc468bb67153d3346a37eae3d394808fc75d`](https://github.com/NixOS/nixpkgs/commit/5b31dc468bb67153d3346a37eae3d394808fc75d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5b31dc468bb67153d3346a37eae3d394808fc75d..pull/590164/head))
Merge: [`c8ab14a202a1646e51296c61d552744ee2f76296`](https://github.com/NixOS/nixpkgs/commit/c8ab14a202a1646e51296c61d552744ee2f76296)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44818510796/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kpgjsds2r4g6xaaxnaf9lplwqk57x3jn-uclibc-ng-1.0.60
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- uclibc-ng
