From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] python3Packages.colcon: modernizing, python3Packages.colcon-common-extensions: init at 0.3.0
Date: Thu, 10 Dec 2026 14:44:39 +0000
Message-ID: <600364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600364
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210144439.tdJhc89V-97OIhVHFGM1PD7B26My7U0n2zU70cRHVBs@z>

## Things done
- python3Packages.colcon: modernizing, enabled now working tests, added changelog
- python3Packages.colcon-argcomplete: modernizing, enabled now working tests, added changelog
fixes some new errors from #600330
- [python3Packages.colcon-ros: init at 0.5.0](https://github.com/NixOS/nixpkgs/pull/600364/changes/59d9e27e84dabbc683ff54c8e88a42bb272a59ab)
- [python3Packages.colcon-powershell: init at 0.5.0](https://github.com/NixOS/nixpkgs/pull/600364/changes/11edb6a04cfcdbf557af36fbfac2851a74c6e09a)
- [python3Packages.colcon-cmake: init at 0.2.30](https://github.com/NixOS/nixpkgs/pull/600364/changes/8a2c3d3bc8da50b894e3d92d30c504ea57544116)
- [python3Packages.colcon-common-extensions: init at 0.3.0](https://github.com/NixOS/nixpkgs/pull/600364/changes/3143287b14afae6287f18c8537a7a0745fb1130c)

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/600364
base-commit: 925f0008df0582c91038739e7d5c5574a561fa84
