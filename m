From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hl-log-viewer: 0.36.3 -> 0.36.8
Date: Fri, 30 Oct 2026 08:18:17 +0000
Message-ID: <579866.c6518334028@nixpkgs.nixlore.dev>
In-Reply-To: <579866@nixpkgs.nixlore.dev>
References: <579866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579866#issuecomment-6518334028
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030081817.qRIsVe4Rj1MtUcLAU25XMX0f2PrJJiGB2AiWoT7e-j4@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579866`
Commit: [`ebec49924df9c936fa5e64620f4f36d160b3f975`](https://github.com/NixOS/nixpkgs/commit/ebec49924df9c936fa5e64620f4f36d160b3f975) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ebec49924df9c936fa5e64620f4f36d160b3f975..pull/579866/head))
Merge: [`75114040ab53c41bc663bfb2e19bedfbbb46b079`](https://github.com/NixOS/nixpkgs/commit/75114040ab53c41bc663bfb2e19bedfbbb46b079)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41022832782/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6p780cw9lacg00nrqwsdan8m9jszppba-hl-log-viewer-0.36.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4pfydlv1qkz6hjzslvy1ahxdncwxa8rm-hl-log-viewer-0.36.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gjwb2si4wy7xprgzikv7vzahjskfvplk-hl-log-viewer-0.36.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hl-log-viewer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hl-log-viewer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hl-log-viewer
