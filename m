From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LanguageClient-neovim : 2018-03-6 -> 2018-06-12
Date: Sat, 16 Jun 2018 11:50:38 +0000
Message-ID: <42072.c397807228@nixpkgs.nixlore.dev>
In-Reply-To: <42072@nixpkgs.nixlore.dev>
References: <42072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42072#issuecomment-397807228
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42072&attempt_id=006ed781-7a39-4840-b35e-03e6d0601c66)

Attempted: vimPlugins.LanguageClient-neovim

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w38q7paw8zy63kkzqpgyv510ljwzvp1j-vimplugin-LanguageClient-neovim-2018-06-12
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/w38q7paw8zy63kkzqpgyv510ljwzvp1j-vimplugin-LanguageClient-neovim-2018-06-12
/nix/store/w38q7paw8zy63kkzqpgyv510ljwzvp1j-vimplugin-LanguageClient-neovim-2018-06-12/share/vim-plugins/LanguageClient-neovim/ci/script.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash"
/nix/store/w38q7paw8zy63kkzqpgyv510ljwzvp1j-vimplugin-LanguageClient-neovim-2018-06-12/share/vim-plugins/LanguageClient-neovim/install.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
/nix/store/w38q7paw8zy63kkzqpgyv510ljwzvp1j-vimplugin-LanguageClient-neovim-2018-06-12/share/vim-plugins/LanguageClient-neovim/tests/wrapper-server.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash"
/nix/store/w38q7paw8zy63kkzqpgyv510ljwzvp1j-vimplugin-LanguageClient-neovim-2018-06-12/share/vim-plugins/LanguageClient-neovim/tests/test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/w38q7paw8zy63kkzqpgyv510ljwzvp1j-vimplugin-LanguageClient-neovim-2018-06-12...
/nix/store/w38q7paw8zy63kkzqpgyv510ljwzvp1j-vimplugin-LanguageClient-neovim-2018-06-12
```
