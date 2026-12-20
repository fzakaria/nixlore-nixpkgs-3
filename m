From: "PandapipBot" <PandapipBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Sun, 20 Dec 2026 16:46:30 +0000
Message-ID: <432526.c7890578388@nixpkgs.nixlore.dev>
In-Reply-To: <432526@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#issuecomment-7890578388
X-GitHub-Login: PandapipBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 432526 --tests`
Commit: [`84421d75954ce09d8d8a1450bc777a4f71d597ed`](https://github.com/NixOS/nixpkgs/commit/84421d75954ce09d8d8a1450bc777a4f71d597ed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/84421d75954ce09d8d8a1450bc777a4f71d597ed..pull/432526/head))
Merge: [`4908ad35e2a2a71e4a14ad8579d710d9bc4c36ae`](https://github.com/NixOS/nixpkgs/commit/4908ad35e2a2a71e4a14ad8579d710d9bc4c36ae)

Logs: https://github.com/PandapipBot/nixpkgs-review-gha/actions/runs/50651454153/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/xc8fpxajkgqynb61n5rbyx38dlp1pwdb-sdformat-16.1.0-debug \
  /nix/store/qcy9jx7q816hdgz3qk7z0kqrfaijpvb4-gz-tools-2.0.4 \
  /nix/store/7ksdiwcagg8q9dbj53vk857kcfhzb731-gz-tools-smoke-test-salted-i8niy711gy4h \
  /nix/store/9q3c4fi21zdl2nwi2hmp0a5s799l9rz7-sdformat-gz-plugin-test-salted-rpgfq03ag3ab \
  /nix/store/04a2r5vlg6v6lv07px7w1wfba1rhxh9i-sdformat-16.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/r9xlmyv0wgfpggwbyl00d7ar1lj817g1-sdformat-16.1.0 \
  /nix/store/in9q5hqyjg9pv0wb0vxfzlwdzkpyw2qz-sdformat-gz-plugin-test-salted-881ghfbhfxcq \
  /nix/store/6fa54yh9np5ns2v4qp1qqc1m4q9xbqpb-sdformat-16.1.0-debug \
  /nix/store/aynxwnqbw6f8m944i02sk5r0q4bxg66w-gz-tools-2.0.4 \
  /nix/store/4cs0kadn2l0a56cyrlcj9ayj6ivxgpqz-gz-tools-smoke-test-salted-28wk26rs1960
```
---
### `x86_64-linux`

  :white_check_mark: 2 tests built:

- gz-tools.tests.smoke
- sdformat.tests.gz-plugin

  :white_check_mark: 2 packages built:

- gz-tools
- sdformat

---
### `aarch64-linux`

  :white_check_mark: 2 tests built:

- gz-tools.tests.smoke
- sdformat.tests.gz-plugin

  :white_check_mark: 2 packages built:

- gz-tools
- sdformat

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
