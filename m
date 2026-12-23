From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] changedetection-io: 0.70.4 -> 0.71.5, pyppeteer-ng: 2.0.0rc13 -> 2.0.1
Date: Wed, 23 Dec 2026 22:13:06 +0000
Message-ID: <606669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606669
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223221306.NhqrFlUAuf5Or6--SPVl59lVS9wXkdg1w99Xile_A0I@z>

Bump changedetection-io to 0.71.5 and pyppeteer-ng to 2.0.1.

The changedetection-io 0.71 releases fix 34 [published advisories](https://github.com/dgtlmoon/changedetection.io/security/advisories?state=published) that affect 0.70.4.

Changelogs:

- [changedetection-io 0.71.1](https://github.com/dgtlmoon/changedetection.io/releases/tag/0.71.1): signs everyone out once, and queues notifications with retries
- [changedetection-io 0.71.2](https://github.com/dgtlmoon/changedetection.io/releases/tag/0.71.2): turns `ftp://` off by default, and refuses proxies and browsers at private addresses when they are added in the settings
- [changedetection-io 0.71.3](https://github.com/dgtlmoon/changedetection.io/releases/tag/0.71.3): replaces orjson with meteorjson
- [changedetection-io 0.71.4](https://github.com/dgtlmoon/changedetection.io/releases/tag/0.71.4): more security fixes
- [changedetection-io 0.71.5](https://github.com/dgtlmoon/changedetection.io/releases/tag/0.71.5): bug fixes
- [pyppeteer-ng 2.0.1](https://github.com/dgtlmoon/pyppeteer-ng/blob/2.0.1/CHANGELOG.md)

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

> AI use: Claude Code helped with this PR. That may include research, investigation, writing code and code comments, running tests, and drafting commit messages and this description. Each commit it helped with names the exact model version. A human reviewed all of the text and the full diff.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606669
base-commit: c844c734907996d0ba3628f9b4815934b41e6248
