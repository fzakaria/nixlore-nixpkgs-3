From: "M0streng0" <M0streng0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rcu: 5.1.1 -> 5.1.3
Date: Wed, 30 Dec 2026 15:03:55 +0000
Message-ID: <609466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609466
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230150355.Xl8iF7RvkNkF5mNt_0rFefDnDOuyBNSMlVfpI-4qp4s@z>

Version update; rebased the SyntaxWarnings patch for 5.1.3 and fixed a couple of factual errors in the patch comment.

## Upstream changes

_December 22, 2026_
A new version, v5.1.3, was posted to the RCU-Announce mailing list. It improves compatibility with system software 3.29).

_October 30, 2026_
A new compatibility table was posted for system software 3.29 and RCU v5.1.1. To get it, press the Fetch Compatibility button in the About RCU pane.

https://github.com/user-attachments/assets/2aa28f17-7959-463b-8326-b06e5e727e3f

The paramiko 5.x port and urllib cafile patches are unchanged; the SyntaxWarnings patch needed a rebase for 5.1.3, and the patch-explanation comment got a few factual corrections.
All three compatibility patches have already been submitted upstream to the RCU developer.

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
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/609466
base-commit: be8af2d8da31fd1e3b247733c60574368781f5b4
