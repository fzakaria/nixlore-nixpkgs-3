From: "amiloradovsky" <amiloradovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dale: 20170416 -> 20170419
Date: Wed, 19 Apr 2017 05:31:26 +0000
Message-ID: <25013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25013
X-GitHub-Login: amiloradovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- now builds on x86-32 too (+ tests)
- fairer platforms declaration
- corrected the license information

###### Motivation for this change

increased portability and minor corrections

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [X] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25013
base-commit: b0179351036a870da8c1a89c991a359a73aab0e2
