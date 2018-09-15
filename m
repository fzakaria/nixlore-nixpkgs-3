From: "baldo" <baldo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] scrcpy: 1.2 -> 1.3
Date: Sat, 15 Sep 2018 22:05:15 +0000
Message-ID: <46722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46722
X-GitHub-Login: baldo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update to newest version: Running 1.2 I ran into issues when changing my Pixel 2's resolution, 1.3 seems to have fixed those.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Also tested with updated android-platform-tools from PR #46720.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46722
base-commit: d3d465e32f53dd88c2b4229c207ff7d005098f1d
