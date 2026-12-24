From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] liquidprompt: 2.2.1 -> 2.3.1
Date: Thu, 24 Dec 2026 16:06:21 +0000
Message-ID: <606964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606964
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224160621.CrUvYTuPZQeeMt1p7A-B3EE74_wPP84FYx6twGlbFVU@z>

Update Liquid Prompt from 2.2.1 to 2.3.1.

- [Release notes v2.3.1](https://github.com/liquidprompt/liquidprompt/releases/tag/v2.3.1)
- [Release notes v2.3.0](https://github.com/liquidprompt/liquidprompt/releases/tag/v2.3.0)
- [Upstream diff](https://github.com/liquidprompt/liquidprompt/compare/v2.2.1...v2.3.1)

This release adds support for gitstatusd and shpool, improves path formatting, updates Nerd Fonts symbols, introduces help for public functions, and includes various bug fixes.

The package builds cleanly. Core functionality was manually verified in both Bash and Zsh, including:

- Prompt initialization.
- Directory navigation and Git status display.
- Public function help (`lp_help`).
- Toggling the prompt on and off (`prompt_on` and `prompt_off`).
- Installation of upstream prompt templates alongside the existing themes and presets.
- Building and installing the three upstream manual pages: `liquidprompt(3)`, `liquidprompt(5)` and `liquidprompt(7)`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606964
base-commit: d817aeaeeded5dc631346f346feb887e9391d79f
