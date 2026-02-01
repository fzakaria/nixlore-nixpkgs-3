From: "cjshearer" <cjshearer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] cq-editor: init at 0.7.0
Date: Sun, 01 Feb 2026 22:45:29 +0000
Message-ID: <486070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486070
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260201224529.Fvz5RwnqTz5knywOlqS7BAPkYCPX-0cGdCygpbFRklU@z>

Adds [cq-editor](https://github.com/CadQuery/CQ-editor), [cadquery](https://github.com/CadQuery/cadquery), and their dependencies.

The latest attempt for some of these dependencies (notably cadquery/cadquery-ocp) stalled in [this PR](https://github.com/NixOS/nixpkgs/pull/433247).

If someone else with experience packaging this (@tnytown, @vincentbernat, @marcus7070) would like to jump in as a maintainer for these, please feel free!

Also tagging previous reviewers: @Sigmanificient, @qbisi.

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/486070
base-commit: 75bec9f273cd7b83537b48b4a99ff1ee616f71b4
