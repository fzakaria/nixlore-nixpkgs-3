From: "sondr3" <sondr3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Jetbrains CLion: 2018.1.2 -> 2018.1.3
Date: Thu, 07 Jun 2018 10:12:57 +0000
Message-ID: <41624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41624
X-GitHub-Login: sondr3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Not sure if CLions update came out a bit later than the rest, but the latest upgrade in #40812 didn't upgrade CLion so here's my pull request to fix that.

I removed the `/* updated by script */` line because I upgraded it manually, but I can reinstate it if there's need for it.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41624
base-commit: 41cdec2e513dbf78ab0fae5a493f0f8b1354ca5e
