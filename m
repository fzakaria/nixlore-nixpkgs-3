From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] python3Packages.jax: 0.12.0.1 -> 0.12.2
Date: Wed, 18 Nov 2026 14:23:44 +0000
Message-ID: <589937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589937
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118142344.LFvF4drzXpsDjfeCoxJspzZ_9auZ-Qm_c9tb1-MQioI@z>


cc @samuela @ConnorBaker @SomeoneSerge @YorikSar @ethancedwards8

## Things done

- **python3Packages.jax: 0.12.0.1 -> 0.12.2** ([Diff](https://github.com/jax-ml/jax/compare/jax-v0.12.0.1...jax-v0.12.2), [Changelog](https://docs.jax.dev/en/latest/changelog.html))
- **python3Packages.orbax-checkpoint: 0.12.11 -> 0.12.13** ([Diff](https://github.com/google/orbax/compare/v0.12.11...v0.12.13), [Changelog](https://github.com/google/orbax/blob/v0.12.13/checkpoint/CHANGELOG.md))
- **python3Packages.jax-tap: skip failing tests**
- **python3Packages.flax: skip failing tests**
- **python3Packages.flax: fix jax 0.12.2**
- **python3Packages.blackjax: fix build with jax>=0.12.1**

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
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

Assisted-by: OpenCode (mistral-5-flash)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589937
base-commit: b9449fe0749e65d65523c949f595adf285125d6b
