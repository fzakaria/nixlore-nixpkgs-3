From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] element-call: 0.29.0 -> 0.30.2
Date: Tue, 22 Dec 2026 21:29:22 +0000
Message-ID: <606128.c7968386512@nixpkgs.nixlore.dev>
In-Reply-To: <606128@nixpkgs.nixlore.dev>
References: <606128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606128#issuecomment-7968386512
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 606128 --tests`
Commit: [`ea4502bcd986aacb238b7261deef5fe457c38cdd`](https://github.com/NixOS/nixpkgs/commit/ea4502bcd986aacb238b7261deef5fe457c38cdd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea4502bcd986aacb238b7261deef5fe457c38cdd..pull/606128/head))
Merge: [`b92d82a52233bd8cbd524a428c24695c2fcb3859`](https://github.com/NixOS/nixpkgs/commit/b92d82a52233bd8cbd524a428c24695c2fcb3859)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/51171809181/attempts/1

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
