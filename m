From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc_cli: 1.85.2 -> 1.86.1
Date: Thu, 26 Nov 2026 02:20:59 +0000
Message-ID: <592772.c7180718284@nixpkgs.nixlore.dev>
In-Reply-To: <592772@nixpkgs.nixlore.dev>
References: <592772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592772#issuecomment-7180718284
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126022059.vUm7n6-8fo8aAQmm4o-bJDpgTGE_vPPrTHeK2FAPfYU@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592772`
Commit: [`b3ddccfc3d503e7ef5b9b929c13788e57e8acd24`](https://github.com/NixOS/nixpkgs/commit/b3ddccfc3d503e7ef5b9b929c13788e57e8acd24) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b3ddccfc3d503e7ef5b9b929c13788e57e8acd24..pull/592772/head))
Merge: [`86e0046b90345d9a9e74330cf4ba4ca3519034f4`](https://github.com/NixOS/nixpkgs/commit/86e0046b90345d9a9e74330cf4ba4ca3519034f4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45738663153/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vfskx5nc9vc86khwsrwy21lnrk8gqazc-grpc_cli-1.85.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/20i545g7mrhmycj0a6bhaylgl7k3vk3m-grpc_cli-1.85.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grpc_cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grpc_cli
