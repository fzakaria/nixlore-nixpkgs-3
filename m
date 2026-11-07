From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aks-mcp-server: 0.0.20 -> 0.0.24
Date: Sat, 07 Nov 2026 08:15:59 +0000
Message-ID: <584176.c6704377432@nixpkgs.nixlore.dev>
In-Reply-To: <584176@nixpkgs.nixlore.dev>
References: <584176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584176#issuecomment-6704377432
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261107081559.HDubE4OyXM76KCaczST5Ablcyfr7v_iTKl0dXN88DUk@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584176`
Commit: [`79cfa44905d88f96a7e35d47fa755313ec75edb7`](https://github.com/NixOS/nixpkgs/commit/79cfa44905d88f96a7e35d47fa755313ec75edb7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/79cfa44905d88f96a7e35d47fa755313ec75edb7..pull/584176/head))
Merge: [`c4d0984a64abe4926d93ca3da96fb2f5a99ff21a`](https://github.com/NixOS/nixpkgs/commit/c4d0984a64abe4926d93ca3da96fb2f5a99ff21a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42354227327/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x27qimrb23xyhwhrnx2vhgj2mmq6g9bp-aks-mcp-server-0.0.22
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bj1kb22db5z8gyn8l8brz2b8q4sa1k6a-aks-mcp-server-0.0.22
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ifr2ymvby9f0skspszfbyw04klmy4kcc-aks-mcp-server-0.0.22
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aks-mcp-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- aks-mcp-server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- aks-mcp-server
