From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] redshift: drop and rename service to gammastep
Date: Sat, 03 Oct 2026 02:57:39 +0000
Message-ID: <569651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569651
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261003025739.y1nYz17qFb7MwV_2Q3tiMVw7ileDK2Ku1m8frJ4TL4k@z>

- Redshift’s GitHub repository was archived 2026-04-01, the last commit was 2020-06-14
- Redshift has been unmaintained in Nixpkgs since 2025-06-10
- Gammastep is an already-packaged fork, and the service is compatible
- Rename the service to gammastep now that redshift is gone
- Migrate gammastep pkg to pkgs/by-name
- Verified that Gammastep derivation is unchanged by this migration

Would have preferred to do separate commits, but redshift and gammastep were quite coupled so it’s all done as one.

Assisted-by: Pi (Deepseek V4.1 Flash)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `4bca6e391155a38e0e2a5e29e78e00fb53ba8e8b`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ✅ 2 packages built:

- CuboCore.coretoppings
- smart-wallpaper

## Things done

Tested by running svc.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569651
base-commit: 614be9fb89b9628c6b21e758368c4b2a6213451e
