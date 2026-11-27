From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.mongodb.mongodb-vscode: 1.18.0 -> 1.18.5
Date: Fri, 27 Nov 2026 04:59:11 +0000
Message-ID: <593717.c7210253629@nixpkgs.nixlore.dev>
In-Reply-To: <593717@nixpkgs.nixlore.dev>
References: <593717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593717#issuecomment-7210253629
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127045911.RrWMDFL_vdaqxMhklNUn0UFYZp1XzZFa4JK35HK9iEE@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593717`
Commit: [`0ecab39da8d881f1b2194f3cf71475e42f1cd9ab`](https://github.com/NixOS/nixpkgs/commit/0ecab39da8d881f1b2194f3cf71475e42f1cd9ab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0ecab39da8d881f1b2194f3cf71475e42f1cd9ab..pull/593717/head))
Merge: [`9306448a967717a47fb3a75fd7d8ddbb0eed6d59`](https://github.com/NixOS/nixpkgs/commit/9306448a967717a47fb3a75fd7d8ddbb0eed6d59)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45942673593/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0wxdxka42cw3nq8s734pwyl6jz4l8g65-vscode-extension-mongodb-mongodb-vscode-1.18.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ql50cgi9qw9919yyz14hir5yyn4s9xmf-vscode-extension-mongodb-mongodb-vscode-1.18.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xbj630hc5df6na6psgdwz3sjri5gh25y-vscode-extension-mongodb-mongodb-vscode-1.18.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.mongodb.mongodb-vscode

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.mongodb.mongodb-vscode

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.mongodb.mongodb-vscode
