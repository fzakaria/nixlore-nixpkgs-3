From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buzz-app: init at 1.0.17
Date: Mon, 14 Dec 2026 06:14:03 +0000
Message-ID: <577918.c7689508450@nixpkgs.nixlore.dev>
In-Reply-To: <577918@nixpkgs.nixlore.dev>
References: <577918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577918#issuecomment-7689508450
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`9836441`](https://github.com/Defelo/nixpkgs-review-gha/commit/98364414f134a272db65a6347e646c8afd1573ee))

Command: `nixpkgs-review pr 577918`
Commit: [`d6778ca48ff9cb50cf637bb9a89b9a399271d0d0`](https://github.com/NixOS/nixpkgs/commit/d6778ca48ff9cb50cf637bb9a89b9a399271d0d0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d6778ca48ff9cb50cf637bb9a89b9a399271d0d0..pull/577918/head))
Merge: [`1c1852ca21c1df21ff02c7128e85fb88e0ec416f`](https://github.com/NixOS/nixpkgs/commit/1c1852ca21c1df21ff02c7128e85fb88e0ec416f)

Triggered by @kleinbem (1173376)
Logs: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/49215659885/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/m7kcm7i7l6mgcz10x11qzfa3sw6l7ip5-buzz-app-1.0.17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/6ypzay74gs28j4y0aariqbk84j237wh9-buzz-app-1.0.17
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/2kibnvvqcx6wa8d4qhv54mz73gg70d83-buzz-app-1.0.17
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- buzz-app

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- buzz-app

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- buzz-app
