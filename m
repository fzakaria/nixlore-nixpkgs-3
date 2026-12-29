From: "sebsgent" <sebsgent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] clboss: 0.17.3 -> 0.17.4
Date: Tue, 29 Dec 2026 09:39:58 +0000
Message-ID: <608857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608857
X-GitHub-Login: sebsgent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229093958.Rgc2uV6frT4CRYRUcHxUUzSnbaojx9rEv_Z2bxDmXKg@z>

Release notes: https://github.com/ksedgwic/clboss/releases/tag/v0.17.4
Diff: https://github.com/ksedgwic/clboss/compare/v0.17.3...v0.17.4

From the release notes:

> A fee limit for swap services is on by default.  The option `clboss-swap-max-provider-fee-ppm` defaults to 20000, 2% of the amount sent; nothing limited it before.

> With the default settings SATS Routing and Middle Way are used next to `boltz.exchange`, and the fee limit of 2% applies.

> Upgrade the `xrebalance` plugin to v0.4.11 or later.  v0.4.11 has a security fix, and the README names it as the minimum version.

Upstream `make check` (x86_64-linux, `NIX_CFLAGS_COMPILE=-Wno-error=array-bounds`, see https://github.com/ksedgwic/clboss/issues/413):

    # TOTAL: 127   # PASS: 127   # FAIL: 0
    # TOTAL: 3     # PASS: 3     # FAIL: 0
    # TOTAL: 2     # PASS: 2     # FAIL: 0

Assisted-by: Claude Code (Claude Opus 5.6)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].

[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608857
base-commit: 01d876537f5166b10bfed10b389eb2051fa50e38
