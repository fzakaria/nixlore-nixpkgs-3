From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meteor: 3.5.2 -> 3.6.4
Date: Tue, 03 Nov 2026 11:54:33 +0000
Message-ID: <580822.c6603119689@nixpkgs.nixlore.dev>
In-Reply-To: <580822@nixpkgs.nixlore.dev>
References: <580822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580822#issuecomment-6603119689
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261103115433.1rNiQxdF5Qpmtvif6B9XuY47N-PW8ioDj3Jdef6w-j0@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580822`
Commit: [`5496416045730c76e53fac0b8bcca8805dd73fee`](https://github.com/NixOS/nixpkgs/commit/5496416045730c76e53fac0b8bcca8805dd73fee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5496416045730c76e53fac0b8bcca8805dd73fee..pull/580822/head))
Merge: [`14d51ee8a611847ee711fa0b0f977cd9de2cde63`](https://github.com/NixOS/nixpkgs/commit/14d51ee8a611847ee711fa0b0f977cd9de2cde63)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41629972196/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l5lx7hlqn7k00rkhq6h18c40rvbndm1r-meteor-3.5.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0y181p4zxbdx1h9cpf20wnxmpg5ivh75-meteor-3.5.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- meteor

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- meteor
