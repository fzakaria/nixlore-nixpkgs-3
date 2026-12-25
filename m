From: "hkn-alp" <hkn-alp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] simpmusic: init at 2.9.0
Date: Fri, 25 Dec 2026 09:21:30 +0000
Message-ID: <607159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607159
X-GitHub-Login: hkn-alp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225092130.OycI-M3kkT_K6D9Yov2sYPMJlY5f40OXTRiaPdfL_3k@z>

SimpMusic (Source: https://github.com/maxrave-dev/SimpMusic) v2.9.0 is "A cross-platform music app using YouTube Music for backend". Right now, it is only available as an AppImage for Linux; that is why I wanted to add a built-from-source nixpkgs version for my NixOS PC and for those who want to use the nixpkgs version. It is my first time contributing to an open source project and I used AI/LLM to help me learn the process about writing a nixpkgs and debug it. The package is built and testted in NixOS 27.05 (Axolotl) x86_64. 

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
[nixos/tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

Assisted-by: Google Gemini (Gemini Helium)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/607159
base-commit: 1e5cc46be732b0bc593f2f745fd7eb3796722b20
