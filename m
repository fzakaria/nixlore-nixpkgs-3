From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghorg: 1.11.16 -> 1.11.19
Date: Tue, 03 Nov 2026 09:46:04 +0000
Message-ID: <581455.c6600342821@nixpkgs.nixlore.dev>
In-Reply-To: <581455@nixpkgs.nixlore.dev>
References: <581455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581455#issuecomment-6600342821
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261103094604.SuXBbzq-PbfoFCdLctc69CxlCquXrkAtrAwc9XDqaN4@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581455`
Commit: [`bed9e796c064b622030a8a5bd4e16275dfb3e50c`](https://github.com/NixOS/nixpkgs/commit/bed9e796c064b622030a8a5bd4e16275dfb3e50c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bed9e796c064b622030a8a5bd4e16275dfb3e50c..pull/581455/head))
Merge: [`adce1a31cbea8fb19c22c3dbef19b8c076d76d59`](https://github.com/NixOS/nixpkgs/commit/adce1a31cbea8fb19c22c3dbef19b8c076d76d59)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41612132535/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ig1nag4blk9ndwhydpx487fcpi76y1b2-ghorg-1.11.17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kg3fkslyh303sq94qm6z3jiqj1bwg8a5-ghorg-1.11.17
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lymniw665nfvvsnxkm1sdcd6r318ajqg-ghorg-1.11.17
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ghorg

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ghorg

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ghorg
