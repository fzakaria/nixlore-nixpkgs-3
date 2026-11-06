From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixelflasher: 10.0.0.0 -> 12.3.2.0
Date: Fri, 06 Nov 2026 03:40:13 +0000
Message-ID: <568379.c6676239203@nixpkgs.nixlore.dev>
In-Reply-To: <568379@nixpkgs.nixlore.dev>
References: <568379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568379#issuecomment-6676239203
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261106034013.rSWd7G0ysha88q6fKzLnEtlZGVCNkmy4psWqkhNq7EA@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 568379`
Commit: [`5287ab4cc11eac2361bd582afb10ced47c3e3165`](https://github.com/NixOS/nixpkgs/commit/5287ab4cc11eac2361bd582afb10ced47c3e3165) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5287ab4cc11eac2361bd582afb10ced47c3e3165..pull/568379/head))
Merge: [`3ae06f756dcf5d466ac074c32d5638e3861a806b`](https://github.com/NixOS/nixpkgs/commit/3ae06f756dcf5d466ac074c32d5638e3861a806b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42146945216/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lkkssxnyii230syy3xhhjn8py2ja6r6r-pixelflasher-10.2.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/03qcsa9qnc8zzdmcn8yh15w2b7i76rcy-pixelflasher-10.2.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pixelflasher

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pixelflasher
