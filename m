From: "tbracquart" <tbracquart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] luciole: 1.2.0 -> 1.3.0
Date: Tue, 22 Dec 2026 16:51:36 +0000
Message-ID: <606031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606031
X-GitHub-Login: tbracquart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222165136.XZ_sxNqYHsiAVuAUO7nurKhUd_zeibnZaqi5AGGnw1c@z>

Supersedes #606012, which was accidentally closed and could not be
reopened after fixing the commit trailer.

Update luciole from 1.2.0 to 1.3.0.

Changelog: https://noctalia.dev/changelogs/luciole/v1.3.0

Highlights: up to 32 tabs across windows, safer archive extraction
(no longer replaces existing folders), NTFS-3G/NFS/FUSE fixes,
NVIDIA EGL crash fix, translation updates. No new build
dependencies: meson finds all required dependencies with the
existing package definition.

Prepared with AI assistance from Muse (Muse Spark 1.3) for
guidance and review; the change was written, built and tested
locally by me.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Tested by launching `./result/bin/luciole`, navigating folders,
checking image previews and trash.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/606031
base-commit: 700a4d28d771a9f290bccd7929924b047ee023a2
