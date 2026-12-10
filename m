From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/23] gnome: 51.1 -> 51.2
Date: Thu, 10 Dec 2026 21:53:02 +0000
Message-ID: <600515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600515
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210215302.NvpNU_rwJq8XqRvr2luXvXHFUpyoHeQCnOMBpaA_VhE@z>

- Announcement: https://discourse.gnome.org/t/gnome-51-2-is-released/40751
- Changelog: https://download.gnome.org/sources/gnome-build-meta/51/gnome-build-meta-51.2.news

Some of the necessary updates are already on `staging` and/or `master`.

Package updates that are handled separately as they need to go through staging:

- https://github.com/NixOS/nixpkgs/pull/600536
- https://github.com/NixOS/nixpkgs/pull/600538
- https://github.com/NixOS/nixpkgs/pull/600553
- https://github.com/NixOS/nixpkgs/pull/600556
- https://github.com/NixOS/nixpkgs/pull/591847
- https://github.com/NixOS/nixpkgs/pull/600561

Related issues:

- https://github.com/NixOS/nixpkgs/issues/566438
- https://github.com/NixOS/nixpkgs/issues/575925

Previous GNOME update:

- https://github.com/NixOS/nixpkgs/pull/584116

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
    - Verified basic functionality of GNOME in a VM.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`. — For `evolution-data-server`, `libglycin`, `glycin-loaders`, `glycin-thumbnailer`, `mutter`
  - [x] [NixOS tests] in [nixos/tests]. — `nixosTests.gnome{,-extensions}`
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
GitHub: https://github.com/NixOS/nixpkgs/pull/600515
base-commit: 0e246b9ab445ee3e9fe1cfda9143f7a9e349b6ea
