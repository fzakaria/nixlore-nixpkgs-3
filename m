From: "miltador" <miltador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] idea: numerous fixes and improvements
Date: Sat, 01 Apr 2017 09:11:40 +0000
Message-ID: <24526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24526
X-GitHub-Login: miltador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Improve JetBrains IDE packages.
 - Fix #24453: JetBrains IDEs are put under wrong scope
 - sort packages alphabetically in default.nix to reduce a mess
 - update CLion, Datagrip, RubyMine to latest versions
 - add Rider and Gogland IDEs, this makes JetBrains IDE set for NixOS complete

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24526
base-commit: f44ea1fec228bc1fe973b10a665a66e4157f06d4
