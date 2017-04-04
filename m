From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rstudio: 0.98.110 -> 1.1.135
Date: Tue, 04 Apr 2017 09:53:17 +0000
Message-ID: <24615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24615
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a work-in-progress update of Rstudio from 0.98.110 to 1.1.135.

The problem I am stuck on now is that RStudio wants to include a specific version of `pandoc` in its own directory as a dependency. Help wanted!

###### Motivation for this change

Catch up with the latest RStudio release and especially with the major 1.0 release that was made in November. For me as a user I really want at least RStudio 1.0 to happily migrate my RStudio usage from MacOSX to NixOS.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24615
base-commit: d3fff80d00952dd5a187350c4e49d6971168521e
