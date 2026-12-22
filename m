From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] element-call: 0.29.0 -> 0.30.2
Date: Tue, 22 Dec 2026 21:24:18 +0000
Message-ID: <606133.c7968235337@nixpkgs.nixlore.dev>
In-Reply-To: <606133@nixpkgs.nixlore.dev>
References: <606133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606133#issuecomment-7968235337
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 606133 --tests`
Commit: [`328e80d4532f43778f6ea28d33f5c7914553cf19`](https://github.com/NixOS/nixpkgs/commit/328e80d4532f43778f6ea28d33f5c7914553cf19) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/328e80d4532f43778f6ea28d33f5c7914553cf19..pull/606133/head))
Merge: [`e50ebaabc05dae3ba187b22cd60022ba90afbc3f`](https://github.com/NixOS/nixpkgs/commit/e50ebaabc05dae3ba187b22cd60022ba90afbc3f)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/51171850874/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/nd9sn37c3kdyn6mpyb1hvzyszqpv4fxb-element-call-0.30.2 \
  /nix/store/qq988w318qr72fi3mi50xgah308csq78-element-call-test
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/yxx2rylcpk9aabd71g5dkaavkdmjagk3-element-call-0.30.2 \
  /nix/store/y082qn1r0ay6f70i4q8is11qw80wac2n-element-call-test
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/l3lwh5xglabcjb9kdzy91nsdsnmlqrc6-element-call-test \
  /nix/store/2ay2h81hw9zwkc4j1jkhbblwz2kazk20-element-call-0.30.2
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
