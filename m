From: "pirate" <pirate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] {abxbus-js,mercury-parser,papers-dl,podcast-archiver,sharepoint-to-text}: init
Date: Thu, 17 Dec 2026 11:13:21 +0000
Message-ID: <603641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603641
X-GitHub-Login: pirate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217111321.J2WL_9fipITFBGqfw4zqyIfq6-ml84AvxdeoD4hMSO0@z>

[ArchiveBox](https://github.com/ArchiveBox/ArchiveBox) #523852 to make packaging it with nix easier I should first package some of our sub-dependencies:

- [`abxbus-js` 2.5.109](https://github.com/ArchiveBox/abxbus/tree/ccfcaf55063e6ffbf1ae6a42cc199e85ebe30eca/abxbus-ts)
- [`mercury-parser` 3.1.2](https://github.com/jocmp/mercury-parser)
- [`papers-dl` 0.0.26](https://github.com/pirate/papers-dl/commit/ee9cc9e715af8300caddf69cc3e98564e13615ee)
- [`podcast-archiver` 2.3.5](https://codeberg.org/janw/podcast-archiver)
- [`sharepoint-to-text` 3.0.0](https://github.com/Horsmann/sharepoint-to-text)

`aarch64-darwin` · `x86_64-linux` (OrbStack, emulated)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603641
base-commit: 7a7b8ebbebe421d28f0fa60122ab662aab66eacf
