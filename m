From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.2
Date: Sat, 07 Nov 2026 16:30:00 +0000
Message-ID: <584562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261107163000.6ssQaqnMkTRmIhlB2-KOk6FxXwkB4WMDMVkFjZbutkM@z>

Changelog:

- https://github.com/LadybirdBrowser/ladybird/releases/tag/2026.47.7
- https://github.com/LadybirdBrowser/ladybird/releases/tag/2026.47.8
- https://github.com/LadybirdBrowser/ladybird/releases/tag/2026.48.0
- https://github.com/LadybirdBrowser/ladybird/releases/tag/2026.48.1
- https://github.com/LadybirdBrowser/ladybird/releases/tag/2026.48.2
- https://github.com/LadybirdBrowser/ladybird/releases/tag/2026.49.0
- https://github.com/LadybirdBrowser/ladybird/releases/tag/2026.49.1
- https://github.com/LadybirdBrowser/ladybird/releases/tag/2026.49.2
- https://github.com/LadybirdBrowser/ladybird/releases/tag/2026.50.0
- https://github.com/LadybirdBrowser/ladybird/releases/tag/2026.50.1
- https://github.com/LadybirdBrowser/ladybird/releases/tag/2026.50.2
- https://github.com/LadybirdBrowser/ladybird/releases/tag/2026.51.0
- https://github.com/LadybirdBrowser/ladybird/releases/tag/2026.51.1
- https://github.com/LadybirdBrowser/ladybird/releases/tag/2026.51.2

It does add a new file which gets the llvm-libc header needed, I don't know if that should be its own package or not so please let me know.

Fixes WebGL errors on multiple graphics card.

I removed the ICU patch because ICU is now on version 79 so I don't think there will be any more updates to 78.

Resolves: https://github.com/NixOS/nixpkgs/issues/592645

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/584562
base-commit: 5aa9a58db2a5129a312691b37af22d2e03da7a58
