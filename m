From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightwalletd: 0.4.19 -> 0.7.0
Date: Mon, 26 Oct 2026 21:27:33 +0000
Message-ID: <546050.c6427751598@nixpkgs.nixlore.dev>
In-Reply-To: <546050@nixpkgs.nixlore.dev>
References: <546050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546050#issuecomment-6427751598
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261026212733.E6xVAOuRw4UKAhh-4qA11A6JNstnmsTpzBDvXvu5gEk@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 546050`
Commit: [`e74e5f1bb40cd3687f6507542ccb19df1291a43f`](https://github.com/NixOS/nixpkgs/commit/e74e5f1bb40cd3687f6507542ccb19df1291a43f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e74e5f1bb40cd3687f6507542ccb19df1291a43f..pull/546050/head))
Merge: [`00d9dfae29654a88c3aa1ca0a1de7424bacd8d8d`](https://github.com/NixOS/nixpkgs/commit/00d9dfae29654a88c3aa1ca0a1de7424bacd8d8d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40403953988/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v2z1608mb9p4aln0rzwsjwf8v7f3n6a3-lightwalletd-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5gwl4ri9c050s7xkq7xmkk87jv78hcw1-lightwalletd-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lightwalletd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lightwalletd

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- lightwalletd
