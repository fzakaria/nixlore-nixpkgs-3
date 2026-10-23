From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] risor: 2.1.0 -> 2.3.0
Date: Fri, 23 Oct 2026 10:13:11 +0000
Message-ID: <553785.c6362579057@nixpkgs.nixlore.dev>
In-Reply-To: <553785@nixpkgs.nixlore.dev>
References: <553785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553785#issuecomment-6362579057
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023101311.auMm2nlAy8UCE1gsYZWgwvekaAbp-Mqxoyq70g4ug2I@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 553785`
Commit: [`820a15facdaec9fef38f9d962acede1377b05662`](https://github.com/NixOS/nixpkgs/commit/820a15facdaec9fef38f9d962acede1377b05662) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/820a15facdaec9fef38f9d962acede1377b05662..pull/553785/head))
Merge: [`21413a07bebeb389f4d36b281152f5cdf8fbf3d4`](https://github.com/NixOS/nixpkgs/commit/21413a07bebeb389f4d36b281152f5cdf8fbf3d4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39936356557/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9kdq1c7pj0i8gnyw9z3ph5r21s2bfijb-risor-2.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7yvasq9z7rr120izr4b3pp169irwsz62-risor-2.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lkma4n61d6s72ka3fvapa4bi7y2b0s9p-risor-2.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- risor

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- risor

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- risor
