From: "Dawoox" <Dawoox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bonsai-disk-usage: init at 2.3.1
Date: Thu, 19 Nov 2026 20:46:26 +0000
Message-ID: <590588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590588
X-GitHub-Login: Dawoox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119204626.uDimkKkijuBoYlFjdNVoNFZLPJ5RSxgxaSsLcYZ-fUE@z>

New package: `bonsai-disk-usage`. It's a TUI implementation of gnome baobab disk usage viewer. Upstream is available here: https://github.com/orrnithogalum/bonsai

## Things done

Init package `bonsai-disk-usage` as a new package at version `2.3.1`
Package name is `bonsai-disk-usage` as `bonsai` is already [used](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/bo/bonsai/package.nix) and name conflict resolutions in those case is not clear (cf #443984) ~~so any feedback about the package name is appreciated.~~ *(initial package name was `bonsai-tui` but was changed to `bonsai-disk-usage` due to feedbacks)*

~~Still waiting on project author feedback to clear some doubt about the versioning system used thus the PR is marked as draft.~~

~~License was chosen based on project author feedback (cf https://github.com/orrnithogalum/bonsai/issues/4).
Version number was also chosen based on project author feedback (cf https://github.com/orrnithogalum/bonsai/issues/5)~~

Since the initial PR creation, package author has added release number (currently `2.3.1`) and fix the LICENSE on the GitHub repository.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/590588
base-commit: 3cd365f4f59303a8ed73f0c2a1022e20977b185e
