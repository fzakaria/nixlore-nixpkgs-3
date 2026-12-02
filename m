From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] webkitgtk_{4_1,6_0}: 2.54.3 -> 2.54.6
Date: Wed, 02 Dec 2026 19:52:45 +0000
Message-ID: <596781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596781
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202195245.pcsKWBUhESTBRCtXgHuTQgcgjc_OqNnJrpXJknXpGHc@z>

Diff: https://github.com/WebKit/WebKit/compare/webkitgtk-2.54.3...webkitgtk-2.54.5

Changelogs:
- https://webkitgtk.org/2026/12/02/webkitgtk2.54.4-released.html
- https://webkitgtk.org/2026/12/14/webkitgtk2.54.5-released.html
- https://webkitgtk.org/2026/12/23/webkitgtk2.54.6-released.html

Security advisory: https://webkitgtk.org/security/WSA-2026-0008.html
Related security tracker issue: https://github.com/NixOS/nixpkgs/issues/603749

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux — `webkitgtk_{6_0,4_1}`, `epiphany` (revdep of `webkitgtk_6_0`), `devhelp` (revdep of `webkitgtk_4_1`)
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. — `epiphany` and `devhelp` on `x86_64-linux`
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`. — Only the pkg-config tests, the `webkitgtk_4_1` experimental build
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
GitHub: https://github.com/NixOS/nixpkgs/pull/596781
base-commit: 02d6891dacf9b68b56617aa24201c5be53d5b394
