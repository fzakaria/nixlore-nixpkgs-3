From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] age-plugin-tpm: 1.0.1 -> 1.1.0
Date: Wed, 23 Dec 2026 01:45:08 +0000
Message-ID: <606235.c7975364585@nixpkgs.nixlore.dev>
In-Reply-To: <606235@nixpkgs.nixlore.dev>
References: <606235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606235#issuecomment-7975364585
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a2da94d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a2da94da4de1338491f728635a0cbdd09f515f24))

Command: `nixpkgs-review pr 606235 --tests`
Commit: [`3b356d7a626b588b14c39269f9cdc4fc8d9e2a0a`](https://github.com/NixOS/nixpkgs/commit/3b356d7a626b588b14c39269f9cdc4fc8d9e2a0a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3b356d7a626b588b14c39269f9cdc4fc8d9e2a0a..pull/606235/head))
Merge: [`9e1cc347694ad70a0f3500de7f1a63aaef0af9fe`](https://github.com/NixOS/nixpkgs/commit/9e1cc347694ad70a0f3500de7f1a63aaef0af9fe)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/51220399296/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/l3lihksrc40gglfc8fnws2jpimwj6hwk-age-plugin-tpm-1.1.0 \
  /nix/store/0yqd782air7zny8qav3vlyqanysxgk3r-age-plugin-tpm-encrypt \
  /nix/store/3vpnc1326vbr3r4rs5g5v5xw5jmh5kci-vm-test-run-age-plugin-tpm-decrypt
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1529rv3mgdslmjnp7zd1ggx8j3h6h8px-age-plugin-tpm-1.1.0 \
  /nix/store/kn9lb1xmzic662kfl4gqywv55c7ilnkh-age-plugin-tpm-encrypt
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nzrrg7ahxm0h3ghd8x41j10rzwpkrwhn-age-plugin-tpm-encrypt \
  /nix/store/jcv7wvzn49rnv7n8jal8pb9br7nzzcir-age-plugin-tpm-1.1.0
```
---
### `x86_64-linux`
:white_check_mark: 2 tests built:

- age-plugin-tpm.tests.encrypt
- age-plugin-tpm.tests.decrypt
:white_check_mark: 1 package built:

- age-plugin-tpm

---
### `aarch64-linux`
:white_check_mark: 1 test built:

- age-plugin-tpm.tests.encrypt
:white_check_mark: 1 package built:

- age-plugin-tpm
:grey_question: 1 package not supported on this runner:

- age-plugin-tpm.tests.decrypt

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 test built:

- age-plugin-tpm.tests.encrypt
:white_check_mark: 1 package built:

- age-plugin-tpm
:grey_question: 1 package not supported on this runner:

- age-plugin-tpm.tests.decrypt
