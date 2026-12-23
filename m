From: "vghelu49" <vghelu49@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] apm-cli: 0.38.0 -> 1.0.0
Date: Wed, 23 Dec 2026 12:51:38 +0000
Message-ID: <606399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606399
X-GitHub-Login: vghelu49
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223125138.TLKBFSk5A2AnW2IpugSwk320Etth_a_nbePk9Vsftn4@z>

Upgrades `apm-cli` to the upstream release v1.0.0 from December 18th: https://github.com/microsoft/apm/blob/v1.0.0/CHANGELOG.md. It has a few breaking changes.

## Things done
- Adjusted `apm-cli` to the upstream v1.0.0
- Relax apm version checks
  - filelock >= 4.3.3
  - tomlkit >= 0.15.3
  - truststore >= 0.10.5

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]: AI helped with testing the changes and dependency analysis
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux (via podman)
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files: `apm --version`, `apm install` and `apm audit` checked
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`: N/A
  - [ ] [NixOS tests] in [nixos/tests]: N/A
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking:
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
GitHub: https://github.com/NixOS/nixpkgs/pull/606399
base-commit: 8c8f075fd98f1176ed692b7d60eefc9e3b7af5d2
