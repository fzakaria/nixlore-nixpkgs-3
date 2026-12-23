From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] music-assistant: 2.10.6 -> 2.11.1
Date: Wed, 23 Dec 2026 16:08:11 +0000
Message-ID: <606534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223160811.0qF1f0OQr54v7EI_FoZZAWDA4y70L7uOH9z-3Id4EVc@z>

This was a real slog, some of this stuff could be broken out into separate PRs but since it was all relevant directly to music-assistant I kept it here. Happy to break out/change whatever LMK.

- airplay-cli: 0.5.19 -> 0.5.29
- python3Packages.python-slugify: 8.2.4 -> 9.2.1
- python3Packages.pyamplipi: init at 0.4.12
- python3Packages.aioaudiobookshelf: 0.1.25 -> 0.2.2
- python3Packages.alexapy: 1.35.0 -> 1.40.1
- python3Packages.music-assistant-models: 1.1.242 -> 1.1.264
- python3Packages.pywiim: 3.0.2 -> 3.0.17
- python3Packages.aiosendspin: 11.0.0 -> 14.0.0
- toothspin: 0.7.1 -> 0.8.0
- ledfx: remove aiosendspin as 14 is not compatible
- python3Packages.radios_0: init at 0.3.2
- python3Packages.aiolibdatachannel: init at 2026-12-20
- music-assistant: update providers
- music-assistant: 2.10.16 -> 2.11.1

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
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/606534
base-commit: 40cf25503fb68221070048f61eb3e70b1a9b1537
