From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] liblhdcv5: init at 0.2.1
Date: Sat, 17 Oct 2026 03:33:43 +0000
Message-ID: <575109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575109
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261017033343.NOKZe8zfsvKvtbVOLLibYBNdHLHclZaj4j9sjvDlv-Q@z>

Supercedes #571134.
AOSP LHDC v5 Bluetooth encoder library for Linux
https://github.com/DBeidachazi/liblhdcv5

LHDC V5 is a Bluetooth audio codec developed by Savitech and is relatively common in Bluetooth headphones sold in Asia.

PipeWire has merged the following merge request, and its current development branch now includes support for LHDC V5:
https://gitlab.freedesktop.org/pipewire/pipewire/-/merge_requests/2886

If you would like to try out LHDC V5 now, you can use https://github.com/ccicnce113424/nix-packages/blob/main/modules/pipewire-bluez5-lhdc.nix with https://github.com/ccicnce113424/nix-packages/blob/main/pkgs/pipewire-bluez5-lhdc-git/default.nix. Both inspired by https://aur.archlinux.org/packages/pipewire-lhdc-meta.

I tested the built PipeWire with MOONDROP Pudding (TWS earbuds).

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
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/575109
base-commit: 94eaacbe5838f5e68abc9a8525160dfd0f7b39be
