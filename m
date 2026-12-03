From: "0rgl" <0rgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nordend: init at 0.17.0
Date: Thu, 03 Dec 2026 13:32:38 +0000
Message-ID: <597060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597060
X-GitHub-Login: 0rgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203133238.nDO-urapP4GTIeWENGToNcj3z8Ltw3u2lwGUV9ILyx0@z>

[Nordend](https://github.com/0rgl/nordend) 0.17.0, a native C++23 Wayland file manager (GLES 3.00, no GTK/Qt/GLib) for photographers and large directories: raw/DNG/TIFF/JXL/WebP previews, Quick Look, an `xdg-desktop-portal` file chooser, archive browsing, split view, batch rename and a disk usage analyzer.

Changes since the last review: the version is 0.17.0, the upstream repository moved from `0rgl/nordend-fm` to `0rgl/nordend`, and `sdbus-cpp_2` is gone from the inputs because Nordend now talks D-Bus with its own client.

AI disclosure: the update to 0.17.0 and this summary were prepared with Claude Code (Claude Opus 5.5); the commit carries an `Assisted-by:` trailer. I reviewed the changes and the build (`nixfmt`, `nix-build` with `doCheck`, `nordend --version`) before pushing.

## Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/597060
base-commit: 59d6a4cf04cf02412c11a0ad5fad93169e33414b
