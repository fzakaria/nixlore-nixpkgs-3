From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-web-unwrapped, element-desktop: 1.12.33 -> 1.12.38
Date: Sat, 19 Dec 2026 09:38:44 +0000
Message-ID: <592161.c7864772994@nixpkgs.nixlore.dev>
In-Reply-To: <592161@nixpkgs.nixlore.dev>
References: <592161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592161#issuecomment-7864772994
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 592161`
Commit: [`dd25b71a7494e545776d63deec7f8c9cc8c23f86`](https://github.com/NixOS/nixpkgs/commit/dd25b71a7494e545776d63deec7f8c9cc8c23f86) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dd25b71a7494e545776d63deec7f8c9cc8c23f86..pull/592161/head))
Merge: [`28f0ded8a2ad05d1415ba8473283838ff5590934`](https://github.com/NixOS/nixpkgs/commit/28f0ded8a2ad05d1415ba8473283838ff5590934)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/50470506184/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/mmny2cmvjfabkx9kgw7gxfpv13k4chay-element-web-1.12.38 \
  /nix/store/xjxqvnxzqr2dr455fm83ddppwvq9nrkk-element-desktop-1.12.38
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/q4ldrlrdf59hlkkssxh38m0wbx9pb9qq-element-desktop-1.12.38 \
  /nix/store/hd7hp2zd8aba3cqh3ni07q09wv4c6fbl-element-web-1.12.38
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- element-web (element-web-unwrapped)
- element-desktop

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- element-web (element-web-unwrapped)
- element-desktop

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- element-desktop
- element-web (element-web-unwrapped)
