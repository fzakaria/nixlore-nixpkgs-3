From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vidmerger: 0.4.2 -> 0.4.5
Date: Mon, 30 Nov 2026 00:46:25 +0000
Message-ID: <594997.c7265564781@nixpkgs.nixlore.dev>
In-Reply-To: <594997@nixpkgs.nixlore.dev>
References: <594997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594997#issuecomment-7265564781
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130004625.igDgDOROMBykxjUAwdWh29ArJgQw0VVR185ZPzzWez4@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594997`
Commit: [`88564d4942b24640b6b469e366bcf65a85aa74ee`](https://github.com/NixOS/nixpkgs/commit/88564d4942b24640b6b469e366bcf65a85aa74ee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/88564d4942b24640b6b469e366bcf65a85aa74ee..pull/594997/head))
Merge: [`16bfb44b99cc5cd0a696e0e872179e4987499d2e`](https://github.com/NixOS/nixpkgs/commit/16bfb44b99cc5cd0a696e0e872179e4987499d2e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46329898812/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/al94g1p30w4rc73xpg2a7wndjcggzjw0-vidmerger-0.4.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wnkqxnz2b5pm0g8nzknmvkfkvqh4k3pc-vidmerger-0.4.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/87dj9wfnai56ga9i0z4gr076x0q12xr4-vidmerger-0.4.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vidmerger

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vidmerger

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vidmerger
