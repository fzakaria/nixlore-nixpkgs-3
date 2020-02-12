From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.jellybeans-vim: init at 2019-06-22
Date: Wed, 12 Feb 2020 15:47:22 +0000
Message-ID: <79911.r357563082@nixpkgs.nixlore.dev>
In-Reply-To: <79911@nixpkgs.nixlore.dev>
References: <79911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79911#pullrequestreview-357563082
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM

failure is due to an upstream issue, and I think it will resolve itself as they've had a lot of activity recently
```
[156 built (1 failed), 56 copied (836.9 MiB), 172.7 MiB DL]
error: build of '/nix/store/d3krwbrb3h1mdr5ids9wbvn32ffrgka4-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/79911
1 package failed to build:
vimPlugins.far-vim

80 package built:
vimPlugins.nerdtree vimPlugins.YouCompleteMe vimPlugins.airline vimPlugins.ale vimPlugins.ansible-vim vimPlugins.calendar vimPlugins.coc-eslint vimPlugins.coc-git vimPlugins.coc-go vimPlugins.coc-html vimPlugins.coc-lists vimPlugins.coc-metals vimPlugins.coc-snippets vimPlugins.coc-tsserver vimPlugins.coc-yaml vimPlugins.csv vimPlugins.ctrlp vimPlugins.defx-icons vimPlugins.defx-nvim vimPlugins.denite vimPlugins.deoplete-jedi vimPlugins.easymotion vimPlugins.falcon vimPlugins.fastfold vimPlugins.ferret vimPlugins.fugitive vimPlugins.fzf-vim vimPlugins.jedi-vim vimPlugins.jellybeans-vim vimPlugins.julia-vim vimPlugins.lh-brackets vimPlugins.lightline-vim vimPlugins.multiple-cursors vimPlugins.ncm2 vimPlugins.ncm2-jedi vimPlugins.neomake vimPlugins.neomru vimPlugins.neosnippet vimPlugins.nvim-gdb vimPlugins.nvim-lsp vimPlugins.open-browser vimPlugins.open-browser-github-vim vimPlugins.quickrun vimPlugins.rust-vim vimPlugins.snipmate vimPlugins.tender-vim vimPlugins.unicode-vim vimPlugins.vim-addon-actions vimPlugins.vim-addon-background-cmd vimPlugins.vim-addon-goto-thing-at-cursor vimPlugins.vim-addon-mru vimPlugins.vim-addon-mw-utils vimPlugins.vim-addon-nix vimPlugins.vim-addon-other vimPlugins.vim-addon-syntax-checker vimPlugins.vim-addon-toggle-buffer vimPlugins.vim-addon-xdebug vimPlugins.vim-airline-themes vimPlugins.vim-asterisk vimPlugins.vim-autoformat vimPlugins.vim-better-whitespace vimPlugins.vim-devicons vimPlugins.vim-dispatch vimPlugins.vim-elixir vimPlugins.vim-go vimPlugins.vim-gutentags vimPlugins.vim-html-template-literals vimPlugins.vim-lsc vimPlugins.vim-parinfer vimPlugins.vim-racer vimPlugins.vim-sandwich vimPlugins.vim-snippets vimPlugins.vim-terraform vimPlugins.vim-themis vimPlugins.vim-visual-multi vimPlugins.vim-wakatime vimPlugins.vimtex vimPlugins.vista-vim vimPlugins.xptemplate vimPlugins.zig-vim
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
