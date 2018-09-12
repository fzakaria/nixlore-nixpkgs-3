From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.ncm2: init at 2018-09-03
Date: Wed, 12 Sep 2018 08:43:43 +0000
Message-ID: <46566.c420563936@nixpkgs.nixlore.dev>
In-Reply-To: <46566@nixpkgs.nixlore.dev>
References: <46566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46566#issuecomment-420563936
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46566&attempt_id=19ced5d2-73a6-4dcc-8385-af8f55891893)

Attempted: vimPlugins.LanguageClient-neovim, vimPlugins.ncm2

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/znkcbfizdy5a9i112sl34cb268sp72fy-vimplugin-LanguageClient-neovim-2018-09-07
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/znkcbfizdy5a9i112sl34cb268sp72fy-vimplugin-LanguageClient-neovim-2018-09-07
/nix/store/znkcbfizdy5a9i112sl34cb268sp72fy-vimplugin-LanguageClient-neovim-2018-09-07/share/vim-plugins/LanguageClient-neovim/tests/wrapper-server.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/znkcbfizdy5a9i112sl34cb268sp72fy-vimplugin-LanguageClient-neovim-2018-09-07/share/vim-plugins/LanguageClient-neovim/tests/test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/znkcbfizdy5a9i112sl34cb268sp72fy-vimplugin-LanguageClient-neovim-2018-09-07/share/vim-plugins/LanguageClient-neovim/install.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/znkcbfizdy5a9i112sl34cb268sp72fy-vimplugin-LanguageClient-neovim-2018-09-07/share/vim-plugins/LanguageClient-neovim/ci/script.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/znkcbfizdy5a9i112sl34cb268sp72fy-vimplugin-LanguageClient-neovim-2018-09-07...
/nix/store/znkcbfizdy5a9i112sl34cb268sp72fy-vimplugin-LanguageClient-neovim-2018-09-07
/nix/store/isds8lps82p3w39vf0wrqngvhali78zl-vimplugin-ncm2-2018-09-03
```
