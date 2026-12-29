From: "adibhanna" <adibhanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zennotes-desktop: 2.102.1 -> 2.105.0
Date: Tue, 29 Dec 2026 17:13:31 +0000
Message-ID: <609021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609021
X-GitHub-Login: adibhanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229171331.xtRal5p8HS8YJp89RZEZuxamxMXQPmzeMGs0nu2JKvU@z>

Update `zennotes-desktop` from 2.102.1 to 2.105.0. This updates the version, npm dependency hash and source hash.

[Release notes](https://github.com/ZenNotes/zennotes/releases/tag/v2.105.0)

## Verification

- I reproduced the 2.102.1 source hash on master by computing the NAR hash of the unpacked GitHub tag archive. The same script returned `sha256-BVl0QpVu41Z1oHCcOWsHSqthiRTppi5HaSeRg6knWHs=` for 2.105.0.
- Copied `npmDepsHash` from [release-data.json](https://github.com/ZenNotes/zennotes/blob/489ed8dec67309194a26aafcaa519f267df4ecde/packaging/nix/release-data.json) after the [hash update build](https://github.com/ZenNotes/zennotes/actions/runs/53006176085) passed.
- The [upstream package build](https://github.com/ZenNotes/zennotes/actions/runs/53006673697) passed on x86_64 Linux.
- The exact nixpkgs derivation still needs nixpkgs CI verification.

- Built on platform (exact nixpkgs derivation):
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and core functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`).
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other contributing docs.
- [x] Upstream desktop package build-verified on x86_64-linux.

[NixOS tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/609021
base-commit: 8e740ef66389c2829d126ea9c50c68fe3c9c6b22
