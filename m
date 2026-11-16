From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc: 2.64.0 -> 2.66.0
Date: Mon, 16 Nov 2026 22:57:23 +0000
Message-ID: <588925.c6931897397@nixpkgs.nixlore.dev>
In-Reply-To: <588925@nixpkgs.nixlore.dev>
References: <588925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588925#issuecomment-6931897397
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116225723.TaoBHoQFPHA8zm38pI1IttZ88lwfhh55lois3CV5sYY@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588925`
Commit: [`3d9e739e1aa6cb56263984fa2090f3003192f731`](https://github.com/NixOS/nixpkgs/commit/3d9e739e1aa6cb56263984fa2090f3003192f731) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d9e739e1aa6cb56263984fa2090f3003192f731..pull/588925/head))
Merge: [`aae71f10046d8c4a55bae0660aae1b71272ed90e`](https://github.com/NixOS/nixpkgs/commit/aae71f10046d8c4a55bae0660aae1b71272ed90e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43972698223/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/va4755cwly3klf5228nldf0gsb5rw9sm-crc-2.65.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ymhd5n4fc1gn3qpq3h3w69lhj7daf0w0-crc-2.65.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6hzi4fnxrq2p284s9as0i2hskp6p69xw-crc-2.65.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- crc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- crc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- crc
