From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecrawl-cli: 1.26.3 -> 1.31.0
Date: Wed, 04 Nov 2026 08:09:23 +0000
Message-ID: <577642.c6625921717@nixpkgs.nixlore.dev>
In-Reply-To: <577642@nixpkgs.nixlore.dev>
References: <577642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577642#issuecomment-6625921717
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104080923._cwF6HQ1eB2w36JpERFm3a-oWrIiUNJGv7fvWAurq-8@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 577642`
Commit: [`56a234d3cae3f430a44f96ab59deb9d8c764e88f`](https://github.com/NixOS/nixpkgs/commit/56a234d3cae3f430a44f96ab59deb9d8c764e88f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/56a234d3cae3f430a44f96ab59deb9d8c764e88f..pull/577642/head))
Merge: [`d9d865f467da186e91614384e17c2f260d185e40`](https://github.com/NixOS/nixpkgs/commit/d9d865f467da186e91614384e17c2f260d185e40)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41796845951/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q6lp3l61c0wirggy7k8cjqipgvwp2n76-firecrawl-cli-1.27.0-skills \
  /nix/store/sx3ixvn2zs5gdr39bhv1wmb16fw03873-firecrawl-cli-1.27.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9p7caqk27b0ha25cigf3qa149dm2790r-firecrawl-cli-1.27.0 \
  /nix/store/cgsi29vdddldzjlp8xyf5r1cm92c772r-firecrawl-cli-1.27.0-skills
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2a9472j0xx9zn6p4smglpnf95yzfhhr2-firecrawl-cli-1.27.0-skills \
  /nix/store/9ghj9gnggzqknhlxv7jkmn32wzphzgna-firecrawl-cli-1.27.0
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
