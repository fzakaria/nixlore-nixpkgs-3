From: "brianjmeier" <brianjmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tend: init at 0.0.25
Date: Tue, 22 Dec 2026 21:32:27 +0000
Message-ID: <606153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606153
X-GitHub-Login: brianjmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222213227.FSUke-wbqe4LkSs4OjdSGRwpl3rL7gGswnyge_e4W9o@z>

## Summary

Tend is an agent harness that gives agents a board to explain and organize their work visually.
This package includes the published Linux builds.

Homepage: https://tend.brianmeier.dev/
Source: https://github.com/brianjmeier/tend, MIT licence
Version: 0.0.25, [release notes](https://github.com/brianjmeier/tend/releases/tag/v0.0.25)

## `nixpkgs-review` result

This ran on 0.0.23. The update to 0.0.25 changes only `release.json`: I built it again on `aarch64-linux` with `nix-build -A tend`, and [Tend's CI](https://github.com/brianjmeier/tend/actions/runs/51235911783) built the same package on `x86_64-linux` and `aarch64-linux`.

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `c8686b12e1f835c322d4e00aaa4225b2f70ad34d`

---
### `aarch64-linux`

  ✅ 1 package built:

- tend

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606153
base-commit: 0970d576805942a51a5a7130e8645e6543c9eb89
