From: "dfjay" <dfjay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jdk-mission-control: init at 9.1.2
Date: Tue, 11 Aug 2026 13:28:18 +0000
Message-ID: <551495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551495
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260811132818.1YGkQ3VYncxpU7sdI2xayIZIsrBOInvqJRUnGEkYfp8@z>

Package JDK Mission Control 9.1.2 using the official prebuilt binaries published by Eclipse Adoptium

JDK Mission Control is a profiling and diagnostics application for Java applications and Java Flight Recorder recordings: https://adoptium.net/jmc/

This was prepared independently as an alternative to #515133. Compared with that PR, it also supports aarch64-darwin, aarch64-linux

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/551495
base-commit: 7d353742f6317b904b7682502342bf175b9f9cb5
