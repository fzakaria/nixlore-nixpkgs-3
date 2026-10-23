From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djlint: 1.44.2 -> 1.54.9
Date: Fri, 23 Oct 2026 04:19:44 +0000
Message-ID: <561768.c6357284781@nixpkgs.nixlore.dev>
In-Reply-To: <561768@nixpkgs.nixlore.dev>
References: <561768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561768#issuecomment-6357284781
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023041944.XhTvybBR-gz4sTCLiBtnjNx5MFX-pQGahYVKtX2-ym8@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561768`
Commit: [`79730b23a19acf35345e2f4a825cd1d7c35973d3`](https://github.com/NixOS/nixpkgs/commit/79730b23a19acf35345e2f4a825cd1d7c35973d3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/79730b23a19acf35345e2f4a825cd1d7c35973d3..pull/561768/head))
Merge: [`d525e5a74c63d5a48b677073ce74596cd9d836f0`](https://github.com/NixOS/nixpkgs/commit/d525e5a74c63d5a48b677073ce74596cd9d836f0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39899419828/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hri55bvzdqwaryn0pc8xd1zhbvwm9p1g-djlint-1.47.0-dist \
  /nix/store/77rv820hdcxl2k8ccrw4gbk1rg8c49qs-djlint-1.47.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pbpdavqlnnppmqb54cf9nmr8g60bni1l-djlint-1.47.0 \
  /nix/store/r46csk78i7dkd1r90afsgwnf5cg7krzm-djlint-1.47.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lbswmkvgbjaw08cn5vsq33r88x7hb9n9-djlint-1.47.0-dist \
  /nix/store/p0cvvngk2ivk94cp47sq5z646qy6qbn5-djlint-1.47.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- djlint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- djlint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- djlint
