From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conky: 1.25.5 -> 1.27.2
Date: Fri, 20 Nov 2026 20:51:36 +0000
Message-ID: <590686.c7050325574@nixpkgs.nixlore.dev>
In-Reply-To: <590686@nixpkgs.nixlore.dev>
References: <590686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590686#issuecomment-7050325574
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120205136.pF4AGSGTcPIgfXWmOPx_P0N7mhYewP8dGSBHQfhnfhI@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590686`
Commit: [`9dc74a9b9561e0b500b6c8c0cbac8e72cb152c35`](https://github.com/NixOS/nixpkgs/commit/9dc74a9b9561e0b500b6c8c0cbac8e72cb152c35) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9dc74a9b9561e0b500b6c8c0cbac8e72cb152c35..pull/590686/head))
Merge: [`f9e6a91c67ee5056f3f030b52bdafb5edff846fb`](https://github.com/NixOS/nixpkgs/commit/f9e6a91c67ee5056f3f030b52bdafb5edff846fb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44814295346/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3f313lnd5zlbscbasjbs0q9mb4aar8hp-conky-1.26.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pl9irdd4xb3ixa3miqp7pg016kjmcgqn-conky-1.26.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- conky

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- conky
