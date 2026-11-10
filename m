From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindery: init at 1.56.0
Date: Tue, 10 Nov 2026 13:59:03 +0000
Message-ID: <581268.c6769254860@nixpkgs.nixlore.dev>
In-Reply-To: <581268@nixpkgs.nixlore.dev>
References: <581268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581268#issuecomment-6769254860
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261110135903.AHl9tnetW1zTDKFsYRaVapwAV7Oe5G-Ui6Nny2W_jKo@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 581268`
Commit: [`441490eff2f32d2bbff5836a4e29c7e26ef6bbac`](https://github.com/NixOS/nixpkgs/commit/441490eff2f32d2bbff5836a4e29c7e26ef6bbac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/441490eff2f32d2bbff5836a4e29c7e26ef6bbac..pull/581268/head))
Merge: [`c713200960f30a1181d74f6a32437c4a02001d8f`](https://github.com/NixOS/nixpkgs/commit/c713200960f30a1181d74f6a32437c4a02001d8f)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/42827281748/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/gjg6azapw2nj640ibx0fyb284dvl310c-bindery-1.46.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/f56xysxf81ax9rrjjl4q8bcnpigi34vd-bindery-1.46.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- bindery

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- bindery

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- bindery
