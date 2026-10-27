From: "Nomadcxx" <Nomadcxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sysc-greet: init at 1.4.0
Date: Tue, 27 Oct 2026 10:16:26 +0000
Message-ID: <579610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579610
X-GitHub-Login: Nomadcxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027101626.Ak3q8yTBQ9OUWsvZquYKn8AhT8LRzZiDaYK0tCHkWqw@z>

Add [sysc-greet](https://github.com/Nomadcxx/sysc-greet), a graphical console greeter for greetd. It uses Go and Bubble Tea and runs inside kitty on a Wayland compositor.

Assets and example compositor/kitty configs install under `share/sysc-greet`. The configs use the packaged binary's store path. A NixOS module for `services.greetd` will follow in a separate PR.

Assisted-by: Claude Code (Claude Opus 5.6). I reviewed the work.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`: `sysc-greet --version` reports `sysc-greet 1.4.0`.
  - [x] Ran `nixpkgs-review` on this PR: 1 package built (`sysc-greet`). See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/579610
base-commit: bce88a072d7239b8934ca9fe845bcc85adcc1c19
