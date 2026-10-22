From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] storj-uplink: 1.153.2 -> 1.168.0
Date: Thu, 22 Oct 2026 11:14:20 +0000
Message-ID: <565589.c6339373618@nixpkgs.nixlore.dev>
In-Reply-To: <565589@nixpkgs.nixlore.dev>
References: <565589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565589#issuecomment-6339373618
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022111420.1J6ZbG6d0E96sKT2mqLUBsQTpOKPhlLS805lr0bWP4U@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 565589`
Commit: [`9c06996dad85de8b5be0aedb76715086d08d519a`](https://github.com/NixOS/nixpkgs/commit/9c06996dad85de8b5be0aedb76715086d08d519a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9c06996dad85de8b5be0aedb76715086d08d519a..pull/565589/head))
Merge: [`5ac9a05db1719b9fe3358d5db4d4378292b1c2e4`](https://github.com/NixOS/nixpkgs/commit/5ac9a05db1719b9fe3358d5db4d4378292b1c2e4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39766155828/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/swgmkzl2h4sza9sc2j50vnhymj30sk81-storj-uplink-1.164.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dp43w181manh5ld4872xhjgj9iwr449v-storj-uplink-1.164.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r0393dp35h44jcpvdh434b3w4d4rdlgh-storj-uplink-1.164.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- storj-uplink

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- storj-uplink

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- storj-uplink
