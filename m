From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins: update
Date: Sat, 15 Feb 2020 23:57:44 +0000
Message-ID: <80218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80218
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://github.com/brooth/far.vim/issues/84 was closed

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```
[52 built, 3 copied (90.6 MiB), 19.7 MiB DL]
https://github.com/NixOS/nixpkgs/pull/80218
26 package built:
vimPlugins.SpaceCamp vimPlugins.UltiSnips vimPlugins.YouCompleteMe vimPlugins.calendar vimPlugins.coc-go vimPlugins.coc-metals vimPlugins.coc-solargraph vimPlugins.echodoc vimPlugins.far-vim vimPlugins.gitgutter vimPlugins.julia-vim vimPlugins.lightline-vim vimPlugins.ncm2-ultisnips vimPlugins.neomake vimPlugins.neoterm vimPlugins.nvim-gdb vimPlugins.nvim-lsp vimPlugins.typescript-vim vimPlugins.vader-vim vimPlugins.vim-go vimPlugins.vim-gutentags vimPlugins.vim-ruby vimPlugins.vim-sandwich vimPlugins.vim-themis vimPlugins.vimtex vimPlugins.vista-vim
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80218
base-commit: 6b08d7fd894a06ee5e933caec385d933cb3f988e
