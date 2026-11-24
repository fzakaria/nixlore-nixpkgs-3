From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-desktop: 2.1.0-pre1-unstable-2026-11-07 -> 2.1.0-pre2-unstable-2026-12-20
Date: Tue, 24 Nov 2026 07:14:41 +0000
Message-ID: <592024.c7124776141@nixpkgs.nixlore.dev>
In-Reply-To: <592024@nixpkgs.nixlore.dev>
References: <592024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592024#issuecomment-7124776141
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124071441.cCEyNsr1yZrPh5T9n8qHDIWKWXKrHEhdVZys6n-kMA4@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592024`
Commit: [`a251e3ceb270a9bc3b54bc5e0ede92e5afa414cc`](https://github.com/NixOS/nixpkgs/commit/a251e3ceb270a9bc3b54bc5e0ede92e5afa414cc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a251e3ceb270a9bc3b54bc5e0ede92e5afa414cc..pull/592024/head))
Merge: [`8629fd8f48f1196b10f54a073a8cfaba05a91fff`](https://github.com/NixOS/nixpkgs/commit/8629fd8f48f1196b10f54a073a8cfaba05a91fff)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45344590327/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dybhmzxmvjsglv7hymzs1kg942v2615m-jellyfin-desktop-2.1.0-pre2-unstable-2026-11-20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dhym70y1mcn6y219lk93xkji6scyp70w-jellyfin-desktop-2.1.0-pre2-unstable-2026-11-20
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ld8h10ryv2a9jkrrqiwlm5ha11y9651l-jellyfin-desktop-2.1.0-pre2-unstable-2026-11-20
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jellyfin-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jellyfin-desktop

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jellyfin-desktop
