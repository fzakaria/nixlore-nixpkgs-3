From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: avoid pulling livekit-libwebrtc.dev into the runtime closure
Date: Sun, 20 Dec 2026 10:45:08 +0000
Message-ID: <604983.c7885233979@nixpkgs.nixlore.dev>
In-Reply-To: <604983@nixpkgs.nixlore.dev>
References: <604983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604983#issuecomment-7885233979
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220104508.DWkCFc9TDiXFNJMTTckiNBhlcwYWb50bJzMeL5-LzZw@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 604983`
Commit: [`dd6e1df1ac85314de84988681a0b8c035e70e888`](https://github.com/NixOS/nixpkgs/commit/dd6e1df1ac85314de84988681a0b8c035e70e888) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dd6e1df1ac85314de84988681a0b8c035e70e888..pull/604983/head))
Merge: [`10be613bd0cb68f1aa8bf763a7d2ee84d57f7984`](https://github.com/NixOS/nixpkgs/commit/10be613bd0cb68f1aa8bf763a7d2ee84d57f7984)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/50603424100/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/pw559gb71x4xs59lx93xvjk52y16lr9z-zeditor \
  /nix/store/bl4brd7kjzn5ms499kyx0vn6xfa331a1-zed-editor-1.32.0-remote_server \
  /nix/store/91slm1j5f04rp2cygwrpcr3x1axzhbys-zed-editor-1.32.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/rdalkdnybbvap9dv8gp1a34m53207m13-zeditor \
  /nix/store/9lxj14kfh427y4dqdmdk1i7274qk3gv6-zed-editor-1.32.0 \
  /nix/store/zwzmmbwm4k37svq6cjrb20j38x49lb5c-zed-editor-1.32.0-remote_server
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- zed-editor
- zed-editor-fhs

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- zed-editor
- zed-editor-fhs

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
