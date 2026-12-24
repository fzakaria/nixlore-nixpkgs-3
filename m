From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glances: 5.0.0.1 -> 5.0.1
Date: Thu, 24 Dec 2026 19:37:36 +0000
Message-ID: <607005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607005
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224193736.51de9yc_89Md31zA7P2eUAj9supTQvnclGSeMZZPY_I@z>

Supercedes #606844.

https://github.com/nicolargo/glances/releases/tag/v5.0.1

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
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

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 2aa98879d98abc3b1cd3638302247b4b6c1d5f2d → bc0f05b87315a41c2c83b732d9e0dc724f72a963
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 2aa98879d98abc3b1cd3638302247b4b6c1d5f2d --head 2aa98879d98abc3b1cd3638302247b4b6c1d5f2d --patch 2aa98879d98abc3b1cd3638302247b4b6c1d5f2d...bc0f05b87315a41c2c83b732d9e0dc724f72a963
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → ✅ · 1 package
- `glances.tests.service`

❌ → ✅ · 1 package
- `glances`

### `aarch64-linux`

🚫 → ✅ · 1 package
- `glances.tests.service`

❌ → ✅ · 1 package
- `glances`

### `aarch64-darwin`

🚫 → 🚫 · 1 package
- `glances.tests.service`

❌ → ✅ · 1 package
- `glances`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/607005
base-commit: 2aa98879d98abc3b1cd3638302247b4b6c1d5f2d
