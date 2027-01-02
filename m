From: "tetragongd" <tetragongd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linelf: init at 1.0.0
Date: Sat, 02 Jan 2027 06:34:57 +0000
Message-ID: <610451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610451
X-GitHub-Login: tetragongd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102063457.E3hvkrkjJGaIxUZbw1dnvA5iTQo6Szxojw_e0Bl7gpI@z>

## Description of changes
Add `linelf` (LinELF Is Not ELF), a selection-first modal text editor written in Python.

## Things done
- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-trivial changes: I've read the [contributing guidelines](https://github.com)
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] 25.05 Release Notes (or backporting)
  - [ ] (Optional) Noted the change in Release Notes (`doc/release-notes/rl-2505.section.md`)
- [x] Fits [CONTRIBUTING.md](https://github.com)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/610451
base-commit: 3646589f40ba2442169f6318e296601420d561e2
