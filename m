From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimPlugins: init 4 Plugins
Date: Thu, 03 Oct 2019 09:08:20 +0000
Message-ID: <70309.r296734958@nixpkgs.nixlore.dev>
In-Reply-To: <70309@nixpkgs.nixlore.dev>
References: <70309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70309#pullrequestreview-296734958
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (vimPlugins.YouCompleteMe broken on master due to broken racerd)
diff LGTM
followed vimPlugin commit guidance



```
[49 built (1 failed), 27 copied (755.8 MiB), 179.5 MiB DL]
error: build of '/nix/store/sny5r74xbp8clf174rxqcrvr3smfw470-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/70309
1 package failed to build:
vimPlugins.YouCompleteMe

24 package were build:
vimPlugins.SpaceCamp vimPlugins.Syntastic vimPlugins.airline vimPlugins.coc-lists vimPlugins.coc-rls vimPlugins.coc-tsserver vimPlugins.fastfold vimPlugins.fugitive vimPlugins.ghcid vimPlugins.rust-vim vimPlugins.vim-abolish vimPlugins.vim-asterisk vimPlugins.vim-autoformat vimPlugins.vim-go vimPlugins.vim-indexed-search vimPlugins.vim-lsc vimPlugins.vim-orgmode vimPlugins.vim-pasta vimPlugins.vim-signify vimPlugins.vim-snippets vimPlugins.vim-textobj-variable-segment vimPlugins.vimtex vimPlugins.yats-vim vimPlugins.zenburn
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
