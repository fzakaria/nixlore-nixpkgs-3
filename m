From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctl: 1.169.0 -> 2.18.0
Date: Mon, 02 Nov 2026 10:04:32 +0000
Message-ID: <567903.c6574375603@nixpkgs.nixlore.dev>
In-Reply-To: <567903@nixpkgs.nixlore.dev>
References: <567903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567903#issuecomment-6574375603
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261102100432.IHqzVNVTEHzYDlr5M7rvQZGsmiLUc-Dm-a_y95Ki1Ms@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 567903`
Commit: [`60dba11715e3ba22321cf729ccf342b3ecefb17d`](https://github.com/NixOS/nixpkgs/commit/60dba11715e3ba22321cf729ccf342b3ecefb17d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/60dba11715e3ba22321cf729ccf342b3ecefb17d..pull/567903/head))
Merge: [`2b4f760ce1806a6c0aacbf6129612620004c5ffd`](https://github.com/NixOS/nixpkgs/commit/2b4f760ce1806a6c0aacbf6129612620004c5ffd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41424357234/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wwnrsyzv6m2s7b5awabcgzavw2vjqqf2-doctl-2.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qcagmhqnpmn0xhx8885jkg78d510prya-doctl-2.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- doctl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- doctl

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- doctl
