From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] indilib: 2.2.5 -> 2.2.6.1; indi-3rdparty: 2.2.5 -> 2.2.6
Date: Sat, 19 Dec 2026 14:56:48 +0000
Message-ID: <604689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604689
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219145648.nqceUXjHe4tN5V4YxY0sRl8h8IkyX7h0HYL7nigTnWM@z>

Bumped to newest version, use system gtest, nlohmann_json, hidapi, httplib. Test fix and small cleanup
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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `4b44b36292d006e5fb12ea8d47bdc2d8feafee1c`

---
### `x86_64-linux`

  ✅ 56 packages built:

- indi-3rdparty.indi-avalon
- indi-3rdparty.indi-bresserexos2
- indi-3rdparty.indi-aagcloudwatcher-ng
- indi-3rdparty.indi-duino
- indi-3rdparty.indi-eqmod
- indi-3rdparty.indi-fishcamp
- indi-3rdparty.indi-fli
- indi-3rdparty.indi-ffmv
- indi-3rdparty.indi-astroasis
- indi-3rdparty.indi-gpio
- indi-3rdparty.indi-dsi
- indi-3rdparty.indi-gpsnmea
- indi-3rdparty.indi-inovaplx
- indi-3rdparty.indi-astarbox
- indi-3rdparty.indi-maxdomeii
- indi-3rdparty.indi-mi
- indi-3rdparty.indi-nexdome
- indi-3rdparty.indi-armadillo-platypus
- indi-3rdparty.indi-beefocus
- indi-3rdparty.indi-ocs
- indi-3rdparty.indi-orion-ssg3
- indi-3rdparty.indi-avalonud
- indi-3rdparty.indi-playerone
- indi-3rdparty.indi-qhy
- indi-3rdparty.indi-celestronaux
- indi-3rdparty.indi-rolloffino
- indi-3rdparty.indi-rtklib
- indi-3rdparty.indi-sbig
- indi-3rdparty.indi-shelyak
- indi-3rdparty.indi-starbook
- indi-3rdparty.indi-starbook-ten
- indi-3rdparty.indi-svbony
- indi-3rdparty.indi-sx
- indi-3rdparty.indi-talon6
- indi-3rdparty.indi-atik
- indi-3rdparty.indi-toupbase
- indi-3rdparty.indi-weewx-json
- indi-3rdparty.indi-asi
- indi-3rdparty.indi-aok
- indi-with-drivers
- indilib
- indi-3rdparty.indi-apogee
- indi-3rdparty.indi-pentax
- indi-3rdparty.indi-gphoto
- indi-3rdparty.indi-nightscape
- indi-3rdparty.indi-mgen
- indi-3rdparty.indi-qsi
- indi-3rdparty.indi-limesdr
- indi-3rdparty.indi-nut
- indi-3rdparty.indi-webcam
- indi-3rdparty.indi-gpsd
- indi-3rdparty.indi-gige
- indi-full
- indi-full-nonfree
- stellarium
- kstars

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604689
base-commit: 02d6891dacf9b68b56617aa24201c5be53d5b394
