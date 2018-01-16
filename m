From: "andsild" <andsild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/26] Add and update vim plugins
Date: Tue, 16 Jan 2018 16:19:24 +0000
Message-ID: <33942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33942
X-GitHub-Login: andsild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
New vim plugins are cool. Updates also.

###### Things done
Updated a few vim plugins and added a few others. Can create separate MR's if thats desirable, or merge the commits.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Tested with `:nix-shell -I nixpkgs=~/nixpkgs -p vimPlugins.pluginnames2nix --command "vim-plugin-names-to-nix </dev/null"` and by applying the generated conf to [my own neovim](https://github.com/andsild/dotfiles/blob/master/nixpkgs/pkgs/nvim_config.nix).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33942
base-commit: fccaa2acab1756b018a4f99b51cd7880e199be37
