From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] vimPlugins: init 4 Plugins
Date: Thu, 03 Oct 2019 08:47:50 +0000
Message-ID: <70309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70309
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[asterisk](https://github.com/haya14busa/vim-asterisk): init at 2019-09-23
[vim-indexed-search](https://github.com/henrik/vim-indexed-search): init at 2019-07-04
[vim-textobj-variable-segment](https://github.com/Julian/vim-textobj-variable-segment): init at 2019-05-05
[vim-pasta](https://github.com/sickill/vim-pasta): init at 2018-09-08

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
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

cc @teto @timokau

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70309
base-commit: 45e3058f78e4d861f88499d5e67e9b0ad5e6f509
