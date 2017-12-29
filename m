From: "notpushkin" <notpushkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP: waterfox-bin: init at 56.0.1
Date: Fri, 29 Dec 2017 22:21:40 +0000
Message-ID: <33184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33184
X-GitHub-Login: notpushkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Requested at https://github.com/MrAlex94/Waterfox/issues/297

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] ~~Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`~~ **N/A**
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This is my first Nix package, so if I'm missing something or doing something wrong, please point me at it :) Thanks!

**UPD: please don't merge yet!** Things currently broken:
- Open / save dialogs crash the app, stating “No GSettings schemas are installed on the system” in stderr
- The desktop entry isn't copied to profile

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33184
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
