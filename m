From: "angristan" <angristan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] [WIP] vscodium: init at 1.33.1
Date: Mon, 29 Apr 2019 13:44:21 +0000
Message-ID: <60423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60423
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Resolves: #59028

###### Things done

Based on the [existing vscode expression
](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/default.nix)

- Removed insiders support
- Updated names, executable name, description, paths...
- Updated `src`
- Updated `sourceRoot` because different archive format
- Updated `license` (MIT)

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I'm very new to Nix packaging so please tell me if I made a mess :smile:

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60423
base-commit: 4ec7a6eda993986a2e0e00c999e92e290e9dccac
