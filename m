From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanchego: 1.14.2 -> 1.15.5
Date: Thu, 22 Oct 2026 17:44:29 +0000
Message-ID: <563539.c6347324724@nixpkgs.nixlore.dev>
In-Reply-To: <563539@nixpkgs.nixlore.dev>
References: <563539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563539#issuecomment-6347324724
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022174429.94g1zM55NWfpJLQxYccsH3_o8fZHmA7lL8XTAVmX7k0@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563539`
Commit: [`14ee6c598b62e963fe3636bd4d046139ce1f801c`](https://github.com/NixOS/nixpkgs/commit/14ee6c598b62e963fe3636bd4d046139ce1f801c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14ee6c598b62e963fe3636bd4d046139ce1f801c..pull/563539/head))
Merge: [`3f724424486211654d0a5356e14ff1c99453f05f`](https://github.com/NixOS/nixpkgs/commit/3f724424486211654d0a5356e14ff1c99453f05f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39814183758/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8qa2ws29sar2ajhnnl9z83fhsbssg83l-avalanchego-1.15.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yip829gbzll09j1haawkashyvir5573v-avalanchego-1.15.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8n4xksdp2d8sha8kgdb88r5zv77zjvi1-avalanchego-1.15.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- avalanchego

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- avalanchego

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- avalanchego
