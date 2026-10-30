From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager-ssh: 1.4.2 -> 1.4.6
Date: Fri, 30 Oct 2026 17:20:30 +0000
Message-ID: <507437.c6528917054@nixpkgs.nixlore.dev>
In-Reply-To: <507437@nixpkgs.nixlore.dev>
References: <507437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507437#issuecomment-6528917054
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030172030.5IepM7tyVXw6-aitrrIaEZ6MW6FZNwCDqzv4LNoPDnA@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 507437 --eval local`
Commit: [`d9989ec8b2ec93a40bd9ab7ce4f106e2c246d643`](https://github.com/NixOS/nixpkgs/commit/d9989ec8b2ec93a40bd9ab7ce4f106e2c246d643) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d9989ec8b2ec93a40bd9ab7ce4f106e2c246d643..pull/507437/head))
Merge: [`cbab40fe0ba398810927fd20a328fda041c10003`](https://github.com/NixOS/nixpkgs/commit/cbab40fe0ba398810927fd20a328fda041c10003)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41096872698/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/irwmyj4n19qrq2544xys560b1y7pcrs9-NetworkManager-ssh-1.4.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/24srlmfzwr3iqjs2p2mcw8asfi2qxj7d-NetworkManager-ssh-1.4.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- networkmanager-ssh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- networkmanager-ssh
