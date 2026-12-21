From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-call: 0.29.0 -> 0.30.2
Date: Mon, 21 Dec 2026 10:47:01 +0000
Message-ID: <605279.c7909544666@nixpkgs.nixlore.dev>
In-Reply-To: <605279@nixpkgs.nixlore.dev>
References: <605279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605279#issuecomment-7909544666
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 605279 --tests`
Commit: [`0e670791b7a33f99963b4d0e9c2f6ec5ddd6bcbd`](https://github.com/NixOS/nixpkgs/commit/0e670791b7a33f99963b4d0e9c2f6ec5ddd6bcbd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0e670791b7a33f99963b4d0e9c2f6ec5ddd6bcbd..pull/605279/head))
Merge: [`dc44b9c0e137be897e66338b53cb2a2e3011548b`](https://github.com/NixOS/nixpkgs/commit/dc44b9c0e137be897e66338b53cb2a2e3011548b)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/50781047155/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/6lfhq8f2l0kh32w04p63qq3zr0nxk9ml-element-call-0.30.2 \
  /nix/store/f31m7yqv8g0b107idswd57wh04kb8c75-element-call-test
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/6xw0zf0xx8np5lxghrk4abb654cv30rv-element-call-0.30.2 \
  /nix/store/n6b61m40zswfyp7qzr2597vazkqnnxrc-element-call-test
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/jvlmvdxv1q6gfricx96dig53nsh8m89z-element-call-test \
  /nix/store/z0gxvnc3b4is6c43lfbxh2y76l1q6gsy-element-call-0.30.2
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- element-call.tests.build
:white_check_mark: 1 package built:

- element-call

---
### `aarch64-linux`
:white_check_mark: 1 test built:

- element-call.tests.build
:white_check_mark: 1 package built:

- element-call

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 test built:

- element-call.tests.build
:white_check_mark: 1 package built:

- element-call
