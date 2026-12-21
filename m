From: "NikoPit" <NikoPit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] t3code: 0.1.8 -> 0.1.17
Date: Mon, 21 Dec 2026 13:19:28 +0000
Message-ID: <605531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605531
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog
https://github.com/pingdotgg/t3code/releases/tag/v0.1.9
https://github.com/pingdotgg/t3code/releases/tag/v0.1.10
https://github.com/pingdotgg/t3code/releases/tag/v0.1.11
https://github.com/pingdotgg/t3code/releases/tag/v0.1.12
https://github.com/pingdotgg/t3code/releases/tag/v0.1.13
https://github.com/pingdotgg/t3code/releases/tag/v0.1.14
https://github.com/pingdotgg/t3code/releases/tag/v0.1.15
https://github.com/pingdotgg/t3code/releases/tag/v0.1.16
https://github.com/pingdotgg/t3code/releases/tag/v0.1.17

Note on #589125: that PR already bumps this package to 0.1.16, and this one carries the same packaging work (its first six commits are cherry-picks from it, authorship preserved) plus the 0.1.17 bump in the last commit. Happy to close this in favour of bumping in #589125 instead if that is preferred.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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

Tested with `./result/bin/t3 --version` (`t3 v0.1.17`) and `./result/bin/t3code-desktop --version` (`0.1.17`) on aarch64-darwin.

Disclosure: prepared with an LLM assistant (Mistral Vibe) under my review, with the local build above as verification; the packaging changes originate from @iamanaws in #589125.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/605531
base-commit: 537e4f88009495271aeac2009473f51193d65808
