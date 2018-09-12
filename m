From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.ncm2: init at 2018-09-03
Date: Wed, 12 Sep 2018 08:37:15 +0000
Message-ID: <46566.c420561958@nixpkgs.nixlore.dev>
In-Reply-To: <46566@nixpkgs.nixlore.dev>
References: <46566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46566#issuecomment-420561958
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46566&attempt_id=b0289f32-b0bb-49b4-8836-672864dda9ef)

Attempted: vimPlugins.LanguageClient-neovim, vimPlugins.ncm2

Partial log (click to expand)
```
installing
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/68ah5y8p8wg6pfx5i08fbgr883v27fn9-vimplugin-LanguageClient-neovim-2018-09-07
/nix/store/68ah5y8p8wg6pfx5i08fbgr883v27fn9-vimplugin-LanguageClient-neovim-2018-09-07/share/vim-plugins/LanguageClient-neovim/ci/script.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/68ah5y8p8wg6pfx5i08fbgr883v27fn9-vimplugin-LanguageClient-neovim-2018-09-07/share/vim-plugins/LanguageClient-neovim/install.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/68ah5y8p8wg6pfx5i08fbgr883v27fn9-vimplugin-LanguageClient-neovim-2018-09-07/share/vim-plugins/LanguageClient-neovim/tests/wrapper-server.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/68ah5y8p8wg6pfx5i08fbgr883v27fn9-vimplugin-LanguageClient-neovim-2018-09-07/share/vim-plugins/LanguageClient-neovim/tests/test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/68ah5y8p8wg6pfx5i08fbgr883v27fn9-vimplugin-LanguageClient-neovim-2018-09-07
/nix/store/a4706lq15sm2rn3jrl1xw6k3vcwvk1v2-vimplugin-ncm2-2018-09-03
```
