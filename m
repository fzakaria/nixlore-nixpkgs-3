From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schemacrawler: 18.0.3 -> 18.2.0
Date: Sun, 29 Nov 2026 07:43:52 +0000
Message-ID: <594892.c7252654630@nixpkgs.nixlore.dev>
In-Reply-To: <594892@nixpkgs.nixlore.dev>
References: <594892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594892#issuecomment-7252654630
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129074352.NTSdmRFZg7eyURWyIMjxrpVwAda61nzUPljYrmXJPts@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594892`
Commit: [`7f32a95ad73163cb45300b4502ff9be2c9c80084`](https://github.com/NixOS/nixpkgs/commit/7f32a95ad73163cb45300b4502ff9be2c9c80084) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f32a95ad73163cb45300b4502ff9be2c9c80084..pull/594892/head))
Merge: [`2348785b58d78ed44d5b26b17f5ebaa48e0e5885`](https://github.com/NixOS/nixpkgs/commit/2348785b58d78ed44d5b26b17f5ebaa48e0e5885)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46238701720/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q0dw4i9s5mf6kgcy55mwcl91bhh0fkxm-schemacrawler-18.0.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vkrpbacfjd7a4v7bkg6jp0dxlabap1za-schemacrawler-18.0.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cq17qbszwpzpiy78d5n3jihsdl9cm9cn-schemacrawler-18.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- schemacrawler

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- schemacrawler

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- schemacrawler
