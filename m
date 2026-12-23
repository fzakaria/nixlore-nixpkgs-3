From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] age-plugin-tpm: 1.0.1 -> 1.1.0
Date: Wed, 23 Dec 2026 01:27:26 +0000
Message-ID: <606233.c7974924180@nixpkgs.nixlore.dev>
In-Reply-To: <606233@nixpkgs.nixlore.dev>
References: <606233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606233#issuecomment-7974924180
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a2da94d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a2da94da4de1338491f728635a0cbdd09f515f24))

Command: `nixpkgs-review pr 606233 --tests`
Commit: [`9410ef2d4c4b136fffa181592b2959c622f06f97`](https://github.com/NixOS/nixpkgs/commit/9410ef2d4c4b136fffa181592b2959c622f06f97) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9410ef2d4c4b136fffa181592b2959c622f06f97..pull/606233/head))
Merge: [`7141e0cbca35f3a0c58d199f6dd9c82b22984637`](https://github.com/NixOS/nixpkgs/commit/7141e0cbca35f3a0c58d199f6dd9c82b22984637)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/51217188424/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0yqd782air7zny8qav3vlyqanysxgk3r-age-plugin-tpm-encrypt \
  /nix/store/2f3ppf8q4dhvlg759m1g53k1x6jr0jaq-vm-test-run-age-plugin-tpm-decrypt \
  /nix/store/l3lihksrc40gglfc8fnws2jpimwj6hwk-age-plugin-tpm-1.1.0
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
