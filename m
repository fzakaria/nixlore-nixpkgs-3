From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: 3.32.0 -> 4.5.0
Date: Tue, 03 Nov 2026 06:33:37 +0000
Message-ID: <580868.c6597114872@nixpkgs.nixlore.dev>
In-Reply-To: <580868@nixpkgs.nixlore.dev>
References: <580868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580868#issuecomment-6597114872
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261103063337.F5sYPUT-Z3Egh65qvn0Wign-InFkJRKY1U3IHpxeWDI@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580868`
Commit: [`4e9e83e76b22e9b2f9393f0180f2fc88b87423e3`](https://github.com/NixOS/nixpkgs/commit/4e9e83e76b22e9b2f9393f0180f2fc88b87423e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4e9e83e76b22e9b2f9393f0180f2fc88b87423e3..pull/580868/head))
Merge: [`cdad22e9e2ebf54319e096df54e545812e54a9f0`](https://github.com/NixOS/nixpkgs/commit/cdad22e9e2ebf54319e096df54e545812e54a9f0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41590209188/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pjgrwcb8d7wkzaxhshg846fbr42ykrnw-kata-runtime-4.3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7rbp0g93hycfv6xh5s2vads0077q11c0-kata-runtime-4.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kata-runtime

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kata-runtime
