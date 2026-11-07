From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rendercanvas: 2.7.2 -> 3.1.2
Date: Sat, 07 Nov 2026 09:07:51 +0000
Message-ID: <583932.c6704867666@nixpkgs.nixlore.dev>
In-Reply-To: <583932@nixpkgs.nixlore.dev>
References: <583932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583932#issuecomment-6704867666
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261107090751.sbSLFyNZIAT6-KYCzGA3kcIXcf84MzsZp8Ga0-zJlSU@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 583932`
Commit: [`9eec8f492fda8ed747b0ebbb783ac9b45f699e21`](https://github.com/NixOS/nixpkgs/commit/9eec8f492fda8ed747b0ebbb783ac9b45f699e21) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9eec8f492fda8ed747b0ebbb783ac9b45f699e21..pull/583932/head))
Merge: [`3a3f1099ba0d7864ff19e56bd9cfaf4e8b2a2e63`](https://github.com/NixOS/nixpkgs/commit/3a3f1099ba0d7864ff19e56bd9cfaf4e8b2a2e63)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42357701820/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qgkjbknwjji268zpwxd2s3xn85rfxh3i-python3.13-rendercanvas-3.0.0-dist \
  /nix/store/7q6j673b4s4i3qgl3dkvlvf8i814cqyy-python3.14-wgpu-0.32.0 \
  /nix/store/8pc42p5x0x69wwyyx9qp1xlkii59xq14-python3.13-rendercanvas-3.0.0 \
  /nix/store/7s795cxv3zlx1dp6n3zfhccpbaw4c6qh-python3.14-rendercanvas-3.0.0 \
  /nix/store/jw2q4nm5wvxxkgmp6l4giad3byzmhdxw-python3.13-wgpu-0.32.0 \
  /nix/store/vl0cgp3wbiqz55dkfa8nsf0bkp1hpr3p-python3.13-wgpu-0.32.0-dist \
  /nix/store/jk1bgx6hjpcy1g30d04dlmhiafqrs03x-python3.14-wgpu-0.32.0-dist \
  /nix/store/nlvccmz1fmixjaqvbrw6m0c5111a978z-python3.14-rendercanvas-3.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wgdvwj2rznb5gxs4i5c3kp9a733sl372-python3.13-rendercanvas-3.0.0 \
  /nix/store/n1q2ild6caa50wqy3jps5dy5fb4qvz6x-python3.14-wgpu-0.32.0-dist \
  /nix/store/znvg1b95mayj6c7zsplzb1pdqwvfmhsv-python3.13-wgpu-0.32.0-dist \
  /nix/store/hlqdnlmdcyz83r2z7wnjxfbaap2aiv9d-python3.13-rendercanvas-3.0.0-dist \
  /nix/store/kvdl31f0j9011v7zpzmykswcm4b541rb-python3.14-wgpu-0.32.0 \
  /nix/store/hghzf0jfxhwd7j5sfpaj8j42j7v68hkd-python3.14-rendercanvas-3.0.0-dist \
  /nix/store/9li6ldjihf4zib57bpbiwcagp7ccaqgy-python3.14-rendercanvas-3.0.0 \
  /nix/store/r6k4kizpq4q34wnlznwl5cyjxqwd0wmz-python3.13-wgpu-0.32.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w6ghp7a6qyipykmilql54r6pdkkxbj6f-python3.14-rendercanvas-3.0.0-dist \
  /nix/store/r1i3dk5zgvr0hwd6bi81mr0mawwdj559-python3.14-rendercanvas-3.0.0 \
  /nix/store/3khb3clv398lmf838l47lz9nx2d0xi2l-python3.13-rendercanvas-3.0.0-dist \
  /nix/store/9gpgl0laxz662fmyxpr0mybm8q0507j7-python3.13-rendercanvas-3.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.wgpu
- python314Packages.wgpu
- python313Packages.rendercanvas
- python314Packages.rendercanvas

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.wgpu
- python314Packages.wgpu
- python313Packages.rendercanvas
- python314Packages.rendercanvas

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.wgpu
- python314Packages.wgpu

  :white_check_mark: 2 packages built:

- python313Packages.rendercanvas
- python314Packages.rendercanvas
