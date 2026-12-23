From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] changedetection-io: 0.70.4 -> 0.71.5, pyppeteer-ng: rc13 -> 2.0.1
Date: Wed, 23 Dec 2026 22:13:06 +0000
Message-ID: <606669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606669
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223221306.JIglp0oSl3OcQMTJO_WTRDXC2CoWFolRseeTHQC-l2c@z>

Bump changedetection-io and pyppeteer-ng.

Changelogs:
- https://github.com/dgtlmoon/changedetection.io/releases/tag/0.71.1 (large changes)
- https://github.com/dgtlmoon/changedetection.io/releases/tag/0.71.2 (ftp:// off by default)
- https://github.com/dgtlmoon/changedetection.io/releases/tag/0.71.3
- https://github.com/dgtlmoon/changedetection.io/releases/tag/0.71.4
- https://github.com/dgtlmoon/changedetection.io/releases/tag/0.71.5
- https://github.com/dgtlmoon/pyppeteer-ng/blob/2.0.1/CHANGELOG.md

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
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

> AI use: Claude Code (Claude Opus 5.6) wrote package changes, investigated upstream changes and test failures, ran builds and tests. Human reviewed all changes and wrote the PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606669
base-commit: 623fa923d2dd99177c30c5e256ca54cceb82f32e
