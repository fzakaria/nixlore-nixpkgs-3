From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscode-extensions.reditorsupport.r: prefer R from PATH
Date: Tue, 04 Aug 2026 04:40:59 +0000
Message-ID: <549025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549025
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260804044059.PPx7D7VwkKvV-C3_88lPABb7P0s1BAbxX7ywN5eX6BU@z>

This PR addresses #548951 for the `reditorsupport.r` VS Code extension by wrapping binaries in a shell script that first checks to see if that binary is available on `PATH`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 8a7fb3bc7c62b0b5a1df5d8b2a231a44bc9c6d48 → 60a618b537b858c6db98f95612c364f19cda4a0d
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 8a7fb3bc7c62b0b5a1df5d8b2a231a44bc9c6d48 --head 22e5fbfa4806c4fc54fa5799089692c3cfc75f33 --patch 22e5fbfa4806c4fc54fa5799089692c3cfc75f33...60a618b537b858c6db98f95612c364f19cda4a0d
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 1 package
- `vscode-extensions.reditorsupport.r`

### `aarch64-linux`

✅ → ✅ · 1 package
- `vscode-extensions.reditorsupport.r`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `vscode-extensions.reditorsupport.r`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/549025
base-commit: 8a7fb3bc7c62b0b5a1df5d8b2a231a44bc9c6d48
