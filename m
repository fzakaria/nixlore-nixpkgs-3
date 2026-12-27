From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiki-js_3: 3.6.1 -> 3.13.0
Date: Sun, 27 Dec 2026 13:41:04 +0000
Message-ID: <604439.c8121697652@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439#issuecomment-8121697652
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 604439`
Commit: [`2c8751cefc3562d0aecf8d7d82b585412f729eb8`](https://github.com/NixOS/nixpkgs/commit/2c8751cefc3562d0aecf8d7d82b585412f729eb8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2c8751cefc3562d0aecf8d7d82b585412f729eb8..pull/604439/head))
Merge: [`33013bd7396a9a0734e0a477c2abea2c055b7cb6`](https://github.com/NixOS/nixpkgs/commit/33013bd7396a9a0734e0a477c2abea2c055b7cb6)

Triggered by @Merded (41290484)
Logs: https://github.com/Merded/nixpkgs-review-gha/actions/runs/52116729592/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://merded.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    merded.cachix.org-1:PriR6GbCZkQDYVoQdrOCXQTwquDUUelaiBbYNDR7EX0=
  ' \
  /nix/store/q4jgf35qvgjnr72y0f10kdyy18j7rydw-wiki-js-3.13.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://merded.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    merded.cachix.org-1:PriR6GbCZkQDYVoQdrOCXQTwquDUUelaiBbYNDR7EX0=
  ' \
  /nix/store/li46sjjxvlx6kbkq5cn2qrh1889g9rhf-wiki-js-3.13.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- wiki-js_3

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- wiki-js_3
