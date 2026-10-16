From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] bulwark: 1.14.2 -> 1.26.4, nixos/bulwark: update & improve module, add themes support, bulwark-plugins: add missing plugins from extension store, update
Date: Fri, 16 Oct 2026 17:47:11 +0000
Message-ID: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261016174711.iTzVi_VdMjf1_Cv5VYYaWJzLzvpjgdd8BJRR9HWojgM@z>

Update bulwark to 1.26.4

[Changelog v1.15.0](https://github.com/bulwarkmail/webmail/releases/tag/1.15.0)
[Changelog v1.16.0](https://github.com/bulwarkmail/webmail/releases/tag/1.16.0)
[Changelog v1.17.0](https://github.com/bulwarkmail/webmail/releases/tag/1.17.0)
[Changelog v1.17.1](https://github.com/bulwarkmail/webmail/releases/tag/1.17.1)
[Changelog v1.17.2](https://github.com/bulwarkmail/webmail/releases/tag/1.17.2)
[Changelog v1.18.0](https://github.com/bulwarkmail/webmail/releases/tag/1.18.0)
[Changelog v1.19.0](https://github.com/bulwarkmail/webmail/releases/tag/1.19.0)
[Changelog v1.19.1](https://github.com/bulwarkmail/webmail/releases/tag/1.19.1)
[Changelog v1.20.0](https://github.com/bulwarkmail/webmail/releases/tag/1.20.0)
[Changelog v1.21.0](https://github.com/bulwarkmail/webmail/releases/tag/1.21.0)
[Changelog v1.21.1](https://github.com/bulwarkmail/webmail/releases/tag/1.21.1)
[Changelog v1.21.2](https://github.com/bulwarkmail/webmail/releases/tag/1.21.2)
[Changelog v1.21.3](https://github.com/bulwarkmail/webmail/releases/tag/1.21.3)
[Changelog v1.22.0](https://github.com/bulwarkmail/webmail/releases/tag/1.22.0)
[Changelog v1.22.1](https://github.com/bulwarkmail/webmail/releases/tag/1.22.1)
[Changelog v1.22.2](https://github.com/bulwarkmail/webmail/releases/tag/1.22.2)
[Changelog v1.23.0](https://github.com/bulwarkmail/webmail/releases/tag/1.23.0)
[Changelog v1.24.0](https://github.com/bulwarkmail/webmail/releases/tag/1.24.0)
[Changelog v1.25.0](https://github.com/bulwarkmail/webmail/releases/tag/1.25.0)
[Changelog v1.25.1](https://github.com/bulwarkmail/webmail/releases/tag/1.25.1)
[Changelog v1.25.2](https://github.com/bulwarkmail/webmail/releases/tag/1.25.2)
[Changelog v1.26.0](https://github.com/bulwarkmail/webmail/releases/tag/1.26.0)
[Changelog v1.26.1](https://github.com/bulwarkmail/webmail/releases/tag/1.26.1)
[Changelog v1.26.2](https://github.com/bulwarkmail/webmail/releases/tag/1.26.2)
[Changelog v1.26.3](https://github.com/bulwarkmail/webmail/releases/tag/1.26.3)
[Changelog v1.26.4](https://github.com/bulwarkmail/webmail/releases/tag/1.26.4)

Diff: [https://github.com/bulwarkmail/webmail/compare/1.14.2...1.26.4](https://github.com/bulwarkmail/webmail/compare/1.14.2...1.26.4)

## Plugins

### Official plugins

Now mostly fetched from GitHub tags and some have been updated to newer versions, unfortunately, there is no changelog.

### pgp-true-end-to-end

Updated to  v2.1.1

[Changelog v2.0.1](https://github.com/paulhenry46/pgp-plugin/releases/tag/2.0.1)
[Changelog v2.0.2](https://github.com/paulhenry46/pgp-plugin/releases/tag/2.0.2)
[Changelog v2.0.3](https://github.com/paulhenry46/pgp-plugin/releases/tag/2.0.3)
[Changelog v2.1.0](https://github.com/paulhenry46/pgp-plugin/releases/tag/2.1.0)
[Changelog v2.1.1](https://github.com/paulhenry46/pgp-plugin/releases/tag/2.1.1)
Diff: [https://github.com/paulhenry46/pgp-plugin/compare/2.0.0...2.1.1](https://github.com/paulhenry46/pgp-plugin/compare/2.0.0...2.1.1)

### New plugins

I added all missing plugins from the official extension store

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574920
base-commit: b7782e86d9a3c8ac1981a5efb2fbc4faaa957323
