From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update vim plugins for 18.03
Date: Mon, 12 Mar 2018 12:51:32 +0000
Message-ID: <36860.c372298752@nixpkgs.nixlore.dev>
In-Reply-To: <36860@nixpkgs.nixlore.dev>
References: <36860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36860#issuecomment-372298752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36860&attempt_id=cba7524e-b441-4e58-b916-a31f91b0c00f)

Attempted: vimPlugins.LanguageClient-neovim

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/w35h4rrqxnwn4nx8d5b6c4h5gjrha2ii-vimplugin-LanguageClient-neovim-2018-03-06
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/w35h4rrqxnwn4nx8d5b6c4h5gjrha2ii-vimplugin-LanguageClient-neovim-2018-03-06
/nix/store/w35h4rrqxnwn4nx8d5b6c4h5gjrha2ii-vimplugin-LanguageClient-neovim-2018-03-06/share/vim-plugins/LanguageClient-neovim/ci/release-hook.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/w35h4rrqxnwn4nx8d5b6c4h5gjrha2ii-vimplugin-LanguageClient-neovim-2018-03-06/share/vim-plugins/LanguageClient-neovim/ci/script.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/w35h4rrqxnwn4nx8d5b6c4h5gjrha2ii-vimplugin-LanguageClient-neovim-2018-03-06/share/vim-plugins/LanguageClient-neovim/install.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/w35h4rrqxnwn4nx8d5b6c4h5gjrha2ii-vimplugin-LanguageClient-neovim-2018-03-06/share/vim-plugins/LanguageClient-neovim/tests/test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/w35h4rrqxnwn4nx8d5b6c4h5gjrha2ii-vimplugin-LanguageClient-neovim-2018-03-06/share/vim-plugins/LanguageClient-neovim/wrapper-server.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/w35h4rrqxnwn4nx8d5b6c4h5gjrha2ii-vimplugin-LanguageClient-neovim-2018-03-06...
/nix/store/w35h4rrqxnwn4nx8d5b6c4h5gjrha2ii-vimplugin-LanguageClient-neovim-2018-03-06
```
