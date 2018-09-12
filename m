From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.ncm2: init at 2018-09-03
Date: Wed, 12 Sep 2018 08:46:52 +0000
Message-ID: <46566.c420564937@nixpkgs.nixlore.dev>
In-Reply-To: <46566@nixpkgs.nixlore.dev>
References: <46566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46566#issuecomment-420564937
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46566&attempt_id=807c83ce-aa8d-4e90-818b-3f169ca638aa)

Attempted: vimPlugins.LanguageClient-neovim, vimPlugins.ncm2

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/injhhxa6pgfi4vp269rjbwqmjs58xp4z-vimplugin-LanguageClient-neovim-2018-09-07
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/injhhxa6pgfi4vp269rjbwqmjs58xp4z-vimplugin-LanguageClient-neovim-2018-09-07
/nix/store/injhhxa6pgfi4vp269rjbwqmjs58xp4z-vimplugin-LanguageClient-neovim-2018-09-07/share/vim-plugins/LanguageClient-neovim/ci/script.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/injhhxa6pgfi4vp269rjbwqmjs58xp4z-vimplugin-LanguageClient-neovim-2018-09-07/share/vim-plugins/LanguageClient-neovim/tests/test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/injhhxa6pgfi4vp269rjbwqmjs58xp4z-vimplugin-LanguageClient-neovim-2018-09-07/share/vim-plugins/LanguageClient-neovim/tests/wrapper-server.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/injhhxa6pgfi4vp269rjbwqmjs58xp4z-vimplugin-LanguageClient-neovim-2018-09-07/share/vim-plugins/LanguageClient-neovim/install.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/injhhxa6pgfi4vp269rjbwqmjs58xp4z-vimplugin-LanguageClient-neovim-2018-09-07...
/nix/store/injhhxa6pgfi4vp269rjbwqmjs58xp4z-vimplugin-LanguageClient-neovim-2018-09-07
/nix/store/pmb7pxyc1ggvpxcxxig4g7xjwva3ql78-vimplugin-ncm2-2018-09-03
```
