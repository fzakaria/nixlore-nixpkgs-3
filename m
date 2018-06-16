From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LanguageClient-neovim : 2018-03-6 -> 2018-06-12
Date: Sat, 16 Jun 2018 11:40:07 +0000
Message-ID: <42072.c397806737@nixpkgs.nixlore.dev>
In-Reply-To: <42072@nixpkgs.nixlore.dev>
References: <42072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42072#issuecomment-397806737
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42072&attempt_id=ea7dee54-0090-4978-8711-9543abd97cb5)

Attempted: vimPlugins.LanguageClient-neovim

Partial log (click to expand)
```
building
installing
post-installation fixup
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/qaqday0iqmgcr46hywvnsmvr3rk3znrr-vimplugin-LanguageClient-neovim-2018-06-12
/nix/store/qaqday0iqmgcr46hywvnsmvr3rk3znrr-vimplugin-LanguageClient-neovim-2018-06-12/share/vim-plugins/LanguageClient-neovim/ci/script.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/bash"
/nix/store/qaqday0iqmgcr46hywvnsmvr3rk3znrr-vimplugin-LanguageClient-neovim-2018-06-12/share/vim-plugins/LanguageClient-neovim/install.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/sh"
/nix/store/qaqday0iqmgcr46hywvnsmvr3rk3znrr-vimplugin-LanguageClient-neovim-2018-06-12/share/vim-plugins/LanguageClient-neovim/tests/test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/bash"
/nix/store/qaqday0iqmgcr46hywvnsmvr3rk3znrr-vimplugin-LanguageClient-neovim-2018-06-12/share/vim-plugins/LanguageClient-neovim/tests/wrapper-server.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/bash"
/nix/store/qaqday0iqmgcr46hywvnsmvr3rk3znrr-vimplugin-LanguageClient-neovim-2018-06-12
```
