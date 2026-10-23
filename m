From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosvm: 0-unstable-2026-08-03 -> 0-unstable-2026-12-18
Date: Fri, 23 Oct 2026 12:26:40 +0000
Message-ID: <551946.c6364845806@nixpkgs.nixlore.dev>
In-Reply-To: <551946@nixpkgs.nixlore.dev>
References: <551946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551946#issuecomment-6364845806
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023122640.0d2pa-QErYlxAcohVrAeJSDPLFSwgNFIskF-7c5n02M@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 551946`
Commit: [`a6c4a5d1496ec6c2ffc368fc4943a8fc011c60bd`](https://github.com/NixOS/nixpkgs/commit/a6c4a5d1496ec6c2ffc368fc4943a8fc011c60bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a6c4a5d1496ec6c2ffc368fc4943a8fc011c60bd..pull/551946/head))
Merge: [`a05ab0885ce891107e5533d663c2586d5eacb88b`](https://github.com/NixOS/nixpkgs/commit/a05ab0885ce891107e5533d663c2586d5eacb88b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39951758343/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pp7q5vln9yf3s3bjq845ybkfmli32x9x-crosvm-0-unstable-2026-10-12-debug \
  /nix/store/3js6bncgx5vfg20hyiwf1y57w17qk42c-crosvm-0-unstable-2026-10-12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5i1lkzh1r3ravj41mi7p54x7vqr7cxdb-crosvm-0-unstable-2026-10-12-debug \
  /nix/store/cm7m8b8vr3b3kv24sfdy29fihq7l13bh-crosvm-0-unstable-2026-10-12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- crosvm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- crosvm

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
