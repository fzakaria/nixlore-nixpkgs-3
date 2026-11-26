From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pack: 0.40.10 -> 0.41.0
Date: Thu, 26 Nov 2026 04:40:14 +0000
Message-ID: <592747.c7182798974@nixpkgs.nixlore.dev>
In-Reply-To: <592747@nixpkgs.nixlore.dev>
References: <592747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592747#issuecomment-7182798974
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126044014.IpLCQ1_sTXE37dNxgngTEHrrM7j06KGvo6fp4hGJzuk@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592747`
Commit: [`540468b3d12cb1114275121172946d502ef85d34`](https://github.com/NixOS/nixpkgs/commit/540468b3d12cb1114275121172946d502ef85d34) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/540468b3d12cb1114275121172946d502ef85d34..pull/592747/head))
Merge: [`7d99162e7c8facdd8791aee72677e835cba66755`](https://github.com/NixOS/nixpkgs/commit/7d99162e7c8facdd8791aee72677e835cba66755)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45755123498/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cldr6pzqj65and8kymr05nm78a3b8yjg-pack-0.40.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dxra2d5f88j3idm73vy602892hn8yjrk-pack-0.40.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pl1mzpp0yj64kcdg7v3firvslkddga39-pack-0.40.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pack

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pack

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pack
