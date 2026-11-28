From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqldef: 3.11.30 -> 3.12.0
Date: Sat, 28 Nov 2026 23:56:58 +0000
Message-ID: <594786.c7247769606@nixpkgs.nixlore.dev>
In-Reply-To: <594786@nixpkgs.nixlore.dev>
References: <594786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594786#issuecomment-7247769606
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128235658.Er3EvjlG4Sf09xHmZkuU8V2ux4NgUDyIptHp90thPjM@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594786`
Commit: [`1ab9e4a6f3d8474d25b44493e6410960bd8dcb06`](https://github.com/NixOS/nixpkgs/commit/1ab9e4a6f3d8474d25b44493e6410960bd8dcb06) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1ab9e4a6f3d8474d25b44493e6410960bd8dcb06..pull/594786/head))
Merge: [`b86f9df7b9670b74c4a6152663354f54b7bc847a`](https://github.com/NixOS/nixpkgs/commit/b86f9df7b9670b74c4a6152663354f54b7bc847a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46203554908/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j2493yfsyn9bjn7nnr8jni6rbpb93jy0-sqldef-3.11.31
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g1d7k4s7ishvsylsbml8nzmdzrfzwwrw-sqldef-3.11.31
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0zs22qiq74c4dz6jvss5jrs2l98ydnwp-sqldef-3.11.31
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sqldef

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sqldef

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sqldef
