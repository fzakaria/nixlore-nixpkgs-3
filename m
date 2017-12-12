From: "xrvdg" <xrvdg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hl1110 : init at 3.0.1-1
Date: Tue, 12 Dec 2017 17:14:29 +0000
Message-ID: <32605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32605
X-GitHub-Login: xrvdg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds a driver to cups for the Brother HL1110 printer.

###### Things done

This package is based on  'mfcj470dw-cupswrapper' and 'mfcj470dwlpr', and merged into a single nix file. I've decided to do this because this way because it requires less patching to the scripts and other source files.

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32605
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
