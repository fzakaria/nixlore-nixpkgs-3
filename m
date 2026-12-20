From: "bitplane" <bitplane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Add rars-cli v0.13.5
Date: Sun, 20 Dec 2026 08:08:04 +0000
Message-ID: <604977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604977
X-GitHub-Login: bitplane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220080804.CwXbRH-9wkZaxX43soavs28swBdnLcOP_tlB9mp_eLY@z>

## Things done

Added myself as maintainer for [rars-cli](https://github.com/bitplane/rars/), and packaged it for nix.

`rars` is a free implementation of RAR, originally generated from an AI-developed spec rather than encumbered unrar sources. It supports all RAR versions, including compression, encryption, multi-volume and recovery, and contains a drop in replacement for `unrar`.

As per the commit message trailers, GPT Astra 6.3 assisted with the nix script and testing.

---

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files
  - [x] Ran nixpkgs-review
  - [ ] Package tests at passthru.tests
  - [ ] NixOS tests
  - [x] Tests in lib/tests or pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604977
base-commit: c94845abce388da775e617a354cf0042f9154d00
