From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fcitx5-vinput: 2.5.0 -> 3.0.1
Date: Mon, 14 Dec 2026 03:11:02 +0000
Message-ID: <602165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602165
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214031102.phcMYtieQBgM_58z0_yA6W2omyVLn2hkl4W17BlmrEg@z>

Update `fcitx5-vinput` from 2.5.0 to 3.0.1.

Upstream 3.0 split the project into self-contained packages for Fcitx5, Fcitx4
and IBus, and moved the repository to
[`vinput-universe/vinput`](https://github.com/vinput-universe/vinput). This
attribute keeps providing only the Fcitx5 frontend; the CMake flags now select
it explicitly and disable the other two frontends.

Changelog: <https://github.com/vinput-universe/vinput/releases/tag/v3.0.0>,
<https://github.com/vinput-universe/vinput/releases/tag/v3.0.1>

Prepared with Codex CLI 0.174.0 (model DeepSeek-V4.1-Flash); the submitter
reviews it before marking the PR ready.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/602165
base-commit: f1507a4cee1209339b00652cf7fd52c626eb4550
