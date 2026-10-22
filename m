From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kool: 3.9.0 -> 3.11.0
Date: Thu, 22 Oct 2026 06:19:08 +0000
Message-ID: <572214.c6334189585@nixpkgs.nixlore.dev>
In-Reply-To: <572214@nixpkgs.nixlore.dev>
References: <572214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572214#issuecomment-6334189585
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022061908.L6v92rbqladwKyHMV6jVYomzdL4tngfNdQ8xeANrhBs@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572214`
Commit: [`d5619c1855b36715708a8daad774dc4b2ed6f37f`](https://github.com/NixOS/nixpkgs/commit/d5619c1855b36715708a8daad774dc4b2ed6f37f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d5619c1855b36715708a8daad774dc4b2ed6f37f..pull/572214/head))
Merge: [`56e20b2f7b220f1fd1346190d11850631a9249a2`](https://github.com/NixOS/nixpkgs/commit/56e20b2f7b220f1fd1346190d11850631a9249a2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39479683271/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l391xsv8aq3v2076xfwdzvm40vsg23nm-kool-3.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f9xwagrcdjm7kh7k6algi3abmnb618fi-kool-3.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kool

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kool

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kool
