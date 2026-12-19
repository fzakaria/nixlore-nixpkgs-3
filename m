From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] linux_xanmod, linux_xanmod_latest: 2026-12-19
Date: Sat, 19 Dec 2026 21:08:00 +0000
Message-ID: <604799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604799
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219210800.Pt6eZ5Ruj6m8iR2SjlTY6ioi6vSr5SFl257uFmWHgFw@z>

## Changes

- **linux_xanmod (lts):**
  - 6.18.68 -> 6.18.69
    - Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.69-xanmod1.gz
    - Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.68-xanmod1..6.18.69-xanmod1?from_project_id=51590166

  - 6.18.69 -> 6.18.69-xanmod2
    - Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.69-xanmod2.gz
    - Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.69-xanmod1..6.18.69-xanmod2?from_project_id=51590166

- **linux_xanmod_latest (main):**
	- 7.3.9 -> 7.3.10
	  - Changelog: https://dl.xanmod.org/changelog/7.3/ChangeLog-7.3.10-xanmod1.gz
	  - Diff: https://gitlab.com/xanmod/linux/-/compare/7.3.9-xanmod1..7.3.10-xanmod1?from_project_id=51590166

	- 7.3.10 -> 7.3.10-xanmod2
	  - Changelog: https://dl.xanmod.org/changelog/7.3/ChangeLog-7.3.10-xanmod2.gz
	  - Diff: https://gitlab.com/xanmod/linux/-/compare/7.3.10-xanmod1..7.3.10-xanmod2?from_project_id=51590166

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/604799
base-commit: d91a1ac75a1cbfd9cd993a73e609c405935c6e2e
