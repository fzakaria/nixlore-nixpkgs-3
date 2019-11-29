From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Vim plugins bump
Date: Fri, 29 Nov 2019 10:14:14 +0000
Message-ID: <74612.c559737761@nixpkgs.nixlore.dev>
In-Reply-To: <74612@nixpkgs.nixlore.dev>
References: <74612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74612#issuecomment-559737761
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix build --no-link --keep-going --max-jobs 12 --option build-use-sandbox true -f /home/bemeurer/.cache/nix-review/pr-74612/build.nix
[103 built, 21 copied (782.5 MiB), 174.5 MiB DL]
https://github.com/NixOS/nixpkgs/pull/74612
54 package were built:
vimPlugins.nerdcommenter vimPlugins.YouCompleteMe vimPlugins.airline vimPlugins.alchemist-vim vimPlugins.ale vimPlugins.awesome-vim-colorschemes vimPlugins.calendar vimPlugins.coc-go vimPlugins.coc-lists vimPlugins.coc-nvim vimPlugins.coc-prettier vimPlugins.coc-python vimPlugins.coc-rls vimPlugins.coc-tsserver vimPlugins.coc-yank vimPlugins.dart-vim-plugin vimPlugins.defx-nvim vimPlugins.denite vimPlugins.deol-nvim vimPlugins.deoplete-fish vimPlugins.deoplete-lsp vimPlugins.deoplete-nvim vimPlugins.editorconfig-vim vimPlugins.ensime-vim vimPlugins.falcon vimPlugins.fugitive vimPlugins.fzf-vim vimPlugins.gentoo-syntax vimPlugins.ghcid vimPlugins.gitgutter vimPlugins.gv-vim vimPlugins.lh-brackets vimPlugins.lh-vim-lib vimPlugins.mattn-calendar-vim vimPlugins.ncm2 vimPlugins.ncm2-jedi vimPlugins.neomake vimPlugins.neosnippet-snippets vimPlugins.nvim-yarp vimPlugins.polyglot vimPlugins.rust-vim vimPlugins.semshi vimPlugins.sensible vimPlugins.stylishHaskell vimPlugins.surround vimPlugins.vim-airline-themes vimPlugins.vim-qml vimPlugins.vim-snippets vimPlugins.vim-test vimPlugins.vim-visual-multi vimPlugins.vim-wakatime vimPlugins.vimproc vimPlugins.vimshell vimPlugins.vimtex
```
