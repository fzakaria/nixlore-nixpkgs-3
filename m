From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desync: remove obsolete test skips
Date: Mon, 21 Dec 2026 20:45:56 +0000
Message-ID: <605349.c7926036146@nixpkgs.nixlore.dev>
In-Reply-To: <605349@nixpkgs.nixlore.dev>
References: <605349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605349#issuecomment-7926036146
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 605349 --tests`
Commit: [`0a39e271c365fe302fd415dc3b8dc68f49d0734b`](https://github.com/NixOS/nixpkgs/commit/0a39e271c365fe302fd415dc3b8dc68f49d0734b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0a39e271c365fe302fd415dc3b8dc68f49d0734b..pull/605349/head))
Merge: [`893ab4d4526e1fe0a1dadfe0761f42a76da5331c`](https://github.com/NixOS/nixpkgs/commit/893ab4d4526e1fe0a1dadfe0761f42a76da5331c)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/50892502061/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/hgvw0zch61vqbr8jndgp785kv5ngqc4w-desync-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/7w3859wawsxw8cbkl54d2yb2lfdf4g2n-desync-1.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/f671m21dibq1gjfby20hwggdajywpa98-desync-1.3.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- desync

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- desync

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- desync
