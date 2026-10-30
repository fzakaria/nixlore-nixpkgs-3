From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitebophir: 1.19.1 -> 2.18.64
Date: Fri, 30 Oct 2026 14:33:15 +0000
Message-ID: <575352.c6525298788@nixpkgs.nixlore.dev>
In-Reply-To: <575352@nixpkgs.nixlore.dev>
References: <575352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575352#issuecomment-6525298788
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030143315.4r5-RDWu1gvIYaRlq1RFeaX2euQJ8xJ7shh_K_-Bapg@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 575352`
Commit: [`bf51414d97ce6f776a9aa24ecafc63aafd2b3b8e`](https://github.com/NixOS/nixpkgs/commit/bf51414d97ce6f776a9aa24ecafc63aafd2b3b8e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bf51414d97ce6f776a9aa24ecafc63aafd2b3b8e..pull/575352/head))
Merge: [`b91b0ad156e23ed7c5b7f852c927939fa7f9b5d2`](https://github.com/NixOS/nixpkgs/commit/b91b0ad156e23ed7c5b7f852c927939fa7f9b5d2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41071817791/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iha1wbdzsiv3z2axsinr5inw07yjqbyg-whitebophir-2.18.31
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dpf8dpcq1zlc01i0l29mk8iw22vx34l0-whitebophir-2.18.31
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f9riz857a5jqkiah9njjrvnp01zamdmd-whitebophir-2.18.31
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- whitebophir

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- whitebophir

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- whitebophir
