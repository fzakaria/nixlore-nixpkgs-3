From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sql-proxy: 2.25.3 -> 2.28.4
Date: Fri, 30 Oct 2026 20:01:17 +0000
Message-ID: <559686.c6532330184@nixpkgs.nixlore.dev>
In-Reply-To: <559686@nixpkgs.nixlore.dev>
References: <559686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559686#issuecomment-6532330184
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030200117._WNS4D3dS3OyzTVm2F8z-GJXhMyHR0O8LLUq58g9dGQ@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 559686`
Commit: [`e009b590309a28aac88dac958966197eec9ad72a`](https://github.com/NixOS/nixpkgs/commit/e009b590309a28aac88dac958966197eec9ad72a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e009b590309a28aac88dac958966197eec9ad72a..pull/559686/head))
Merge: [`70eb99c4988c6ce3ec63c26347bba8ac04f11663`](https://github.com/NixOS/nixpkgs/commit/70eb99c4988c6ce3ec63c26347bba8ac04f11663)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41119264498/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5ppkwzz91mbzypf21c0qvda4wryy7j9d-google-cloud-sql-proxy-2.26.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0j0lk17180pfq5ccnnnj0bp6y3pjvyzz-google-cloud-sql-proxy-2.26.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zpm4is9qrnfm2rjj2gq9i12zsqlc5rcy-google-cloud-sql-proxy-2.26.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- google-cloud-sql-proxy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- google-cloud-sql-proxy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- google-cloud-sql-proxy
