From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecrawl-cli: 1.26.3 -> 1.31.0
Date: Sun, 25 Oct 2026 10:04:52 +0000
Message-ID: <577642.c6396285249@nixpkgs.nixlore.dev>
In-Reply-To: <577642@nixpkgs.nixlore.dev>
References: <577642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577642#issuecomment-6396285249
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025100452.ZV3JKUQIfD84W7ji7LDhUL5mdUqcSnREDRiodkcOUQ0@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577642`
Commit: [`67aeef8304096d1aa2ca6db59ab505603c59d58a`](https://github.com/NixOS/nixpkgs/commit/67aeef8304096d1aa2ca6db59ab505603c59d58a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67aeef8304096d1aa2ca6db59ab505603c59d58a..pull/577642/head))
Merge: [`9ef62baceaf312faff64922d1c22532c14dd8080`](https://github.com/NixOS/nixpkgs/commit/9ef62baceaf312faff64922d1c22532c14dd8080)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40182950364/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qq46vz3ddmr1g70jkk6zjpbp516yvm7k-firecrawl-cli-1.26.22-skills \
  /nix/store/2lazskg1sp4hmfzwil4fwag4mxi6v7ja-firecrawl-cli-1.26.22
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w7mcnyr7k40rzlxq9x4igh4knf9g8bgf-firecrawl-cli-1.26.22-skills \
  /nix/store/7aspmnrjh4hy87hrig53k2bp1nyk4kc0-firecrawl-cli-1.26.22
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q4hz3zygjnv7z12294cni0x9yy1z6fhw-firecrawl-cli-1.26.22-skills \
  /nix/store/6sm4rnmzdygj2vhymxmg6agkccavglvw-firecrawl-cli-1.26.22
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- firecrawl-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- firecrawl-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- firecrawl-cli
