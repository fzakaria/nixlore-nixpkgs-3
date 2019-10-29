From: "gjabell" <gjabell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] nixos/vimPlugins: add plugins + update
Date: Tue, 29 Oct 2019 11:46:22 +0000
Message-ID: <72241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72241
X-GitHub-Login: gjabell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Missing plugins in vimPlugins.

###### Things done
Update vimPlugins; add the following vimPlugins:
- calendarVim
- gv-vim
- kotlin-vim
- vim-salve
- utl-vim
- vim-clojure-highlight
- vim-clojure-static
- vim-sexp
- vim-sexp-mappings-for-regular-people
- VimOrganizer

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72241
base-commit: 1e72fa51580dcac77549ffd9e499db6aa74d3286
