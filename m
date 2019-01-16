From: "voobscout" <voobscout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ncurses: 6.1-20181027 -> 6.1-20190112
Date: Wed, 16 Jan 2019 10:49:16 +0000
Message-ID: <54042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54042
X-GitHub-Login: voobscout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v6.1-20181027 url is 404.

###### Motivation for this change
The url for https://invisible-mirror.net/archives/ncurses/current/ncurses-6.1-20181027.tgz produces 404 and this particular version is now available only as a patchset from https://invisible-mirror.net/archives/ncurses/6.1/ncurses-6.1-20181027.patch.gz

Unless there is a hard requirement for 20181027, here's an update to current latest 6.1-20190112

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
in reference to my borked attempt #53942

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54042
base-commit: b0757da432ffc4b1e5b696b51ae81b36feb2d285
