From: "rschaffar" <rschaffar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] npm-lockfile-fix: 0.1.1 -> 0.1.3
Date: Wed, 30 Dec 2026 17:38:36 +0000
Message-ID: <609511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609511
X-GitHub-Login: rschaffar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230173836.N2pq8KYBbg06L2sNjsE7pk67vdo21GC-Vmap3E-dhik@z>

Upstream has fixed https://github.com/jeslie0/npm-lockfile-fix/issues/10
the version mismatch in `setup.py`. The fix unfortunately missed the
v0.1.2 tag, but is included in v0.1.3.

This allows us to remove the workaround introduced in #607248.

[Changelog](https://github.com/jeslie0/npm-lockfile-fix/blob/v0.1.3/CHANGELOG.md)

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
    All 5 affected packages built successfully on x86_64-linux.
  - [x] Verified that the installed Python package metadata reports version 0.1.3.
  - [x] Ran all four upstream tests with mocked npm registry responses.
  - [x] Ran `nixpkgs-vet` and `nixfmt --check`.

[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/609511
base-commit: d03620059790458378de27cb3a0330e0edc74fcd
