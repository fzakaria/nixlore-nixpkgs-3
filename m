From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-authentication-service: 1.31.0 -> 1.31.1
Date: Thu, 17 Dec 2026 20:22:33 +0000
Message-ID: <603898.c7819702655@nixpkgs.nixlore.dev>
In-Reply-To: <603898@nixpkgs.nixlore.dev>
References: <603898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603898#issuecomment-7819702655
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 603898 --tests`
Commit: [`43a63ad86d31852661f9fb0e38b01451983d11f3`](https://github.com/NixOS/nixpkgs/commit/43a63ad86d31852661f9fb0e38b01451983d11f3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/43a63ad86d31852661f9fb0e38b01451983d11f3..pull/603898/head))
Merge: [`b63ceb93d6b1474a471de908a4b67245cb7ecf27`](https://github.com/NixOS/nixpkgs/commit/b63ceb93d6b1474a471de908a4b67245cb7ecf27)

Triggered by @rntpts (325411005)
Logs: https://github.com/rntpts/nixpkgs-review-gha/actions/runs/50141537339/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/33pfvydzzhffm4dgy8iqjngwrjmlp5fk-matrix-authentication-service-1.31.1 \
  /nix/store/x0dmbhs8fs5cm9wj8xz44p6slgjc40ak-vm-test-run-matrix-authentication-service-upstream
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/i3rvp6zj7yb9bcyas2nvp8xy9xn108b4-matrix-authentication-service-1.31.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/a6bnkkxq7c3al8hybz6hy6d6p61cgn89-matrix-authentication-service-1.31.1
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- matrix-authentication-service.tests.matrix-authentication-service
:white_check_mark: 1 package built:

- matrix-authentication-service

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- matrix-authentication-service
:grey_question: 1 package not supported on this runner:

- matrix-authentication-service.tests.matrix-authentication-service

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- matrix-authentication-service
:grey_question: 1 package not supported on this runner:

- matrix-authentication-service.tests.matrix-authentication-service
