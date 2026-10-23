From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsx: 4.23.12 -> 4.23.16
Date: Fri, 23 Oct 2026 04:32:37 +0000
Message-ID: <557899.c6357438769@nixpkgs.nixlore.dev>
In-Reply-To: <557899@nixpkgs.nixlore.dev>
References: <557899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557899#issuecomment-6357438769
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023043237.VifrfDBgBIMRWEpLgAupIxm8QIvaKiHr8I5jUNxdmJs@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557899`
Commit: [`7b19819b6b0339373e79e81bb5b4a6546fbba747`](https://github.com/NixOS/nixpkgs/commit/7b19819b6b0339373e79e81bb5b4a6546fbba747) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b19819b6b0339373e79e81bb5b4a6546fbba747..pull/557899/head))
Merge: [`2263ebd01faf1bff9bd8d3e4a12c4efb2f0165e7`](https://github.com/NixOS/nixpkgs/commit/2263ebd01faf1bff9bd8d3e4a12c4efb2f0165e7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39900037379/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nj26qd26ldnancvjpcw8kr0g92wwgnc6-element-desktop-1.12.30 \
  /nix/store/894qs95ck4zdl33an29cr38s2fazl2qg-papra-26.6.1 \
  /nix/store/mvj141drpcj6129qqyyy17cq0gxx3zry-tsx-4.23.15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7vk13maa85hjz030p7i45lcmz2fzhm1n-papra-26.6.1 \
  /nix/store/yxx1z7zx7m4xx898wd17ilj0lk8siwk8-tsx-4.23.15 \
  /nix/store/4s5l11bg8q9x9h2vdh87i89k5jrchwnm-element-desktop-1.12.30
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- session-desktop

  :white_check_mark: 3 packages built:

- papra
- tsx
- element-desktop

---
### `aarch64-linux`

  :x: 1 package failed to build:

- session-desktop

  :white_check_mark: 3 packages built:

- papra
- tsx
- element-desktop

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- element-desktop
- papra
- session-desktop
- tsx
