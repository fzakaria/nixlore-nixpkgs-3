From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bash: 4.4p12 -> 4.4p19
Date: Fri, 09 Mar 2018 19:12:47 +0000
Message-ID: <36683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36683
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Include patches:

* https://ftp.gnu.org/gnu/bash/bash-4.4-patches/bash44-013
* https://ftp.gnu.org/gnu/bash/bash-4.4-patches/bash44-014
* https://ftp.gnu.org/gnu/bash/bash-4.4-patches/bash44-015
* https://ftp.gnu.org/gnu/bash/bash-4.4-patches/bash44-016
* https://ftp.gnu.org/gnu/bash/bash-4.4-patches/bash44-017
* https://ftp.gnu.org/gnu/bash/bash-4.4-patches/bash44-018
* https://ftp.gnu.org/gnu/bash/bash-4.4-patches/bash44-019

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36683
base-commit: c69d8bf5e606915820b30d6db8fa9dfa39766f67
