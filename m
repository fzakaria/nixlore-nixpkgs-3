From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.amazonwebservices.amazon-q-vscode: 2.9.0 -> 2.13.0
Date: Sun, 22 Nov 2026 08:36:22 +0000
Message-ID: <591602.c7076621384@nixpkgs.nixlore.dev>
In-Reply-To: <591602@nixpkgs.nixlore.dev>
References: <591602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591602#issuecomment-7076621384
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261122083622.PgpwNBXl3PB8dIHucogKCDPXYlQVbQ-ST7vEggnu9TA@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591602`
Commit: [`2a5614b38cdeb9944fedbb95b620436768a551c5`](https://github.com/NixOS/nixpkgs/commit/2a5614b38cdeb9944fedbb95b620436768a551c5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a5614b38cdeb9944fedbb95b620436768a551c5..pull/591602/head))
Merge: [`d36761fd1a6ff062b5398605c891a48bde76e7d0`](https://github.com/NixOS/nixpkgs/commit/d36761fd1a6ff062b5398605c891a48bde76e7d0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45000492888/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/is503rkad0m6qblihx93f8i8i2f3g1sa-vscode-extension-AmazonWebServices-amazon-q-vscode-2.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9zy128gmk7dbhg9z3dzy0pcviixf9pk0-vscode-extension-AmazonWebServices-amazon-q-vscode-2.11.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1ph8gcbikwcc44a8wir78nq6r9nj7jck-vscode-extension-AmazonWebServices-amazon-q-vscode-2.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.amazonwebservices.amazon-q-vscode

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.amazonwebservices.amazon-q-vscode

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.amazonwebservices.amazon-q-vscode
