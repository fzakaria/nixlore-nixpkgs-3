From: "liamnwhite1" <liamnwhite1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] geometry-central: init at 1.1.0
Date: Tue, 09 Jun 2026 12:58:49 +0000
Message-ID: <529925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529925
X-GitHub-Login: liamnwhite1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260609125849.Xq9OF1cSU6c62JuEtpyOwcLNYBgMjpjm80QuffKgF8k@z>

## Summary

Adds `geometry-central` as a new by-name package at version 1.1.0.

`geometry-central` is a C++ library providing algorithms and data structures for discrete differential geometry. The package builds with CMake/Ninja, fetches upstream submodules, uses nixpkgs `eigen` via `GC_EIGEN_LOCATION`, disables optional SuiteSparse support for now, and propagates `eigen` for downstream consumers.

This also adds maintainer entries for `nmwsharp` and `liamnwhite1`, and assigns both as maintainers of the package.

Homepage: https://geometry-central.net  
Changelog: https://github.com/nmwsharp/geometry-central/releases/tag/v1.1.0


## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/529925
base-commit: 519a4e3f69a2c3a0aae9f4a189851d4502aa7cc2
