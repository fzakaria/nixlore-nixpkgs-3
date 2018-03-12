From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update vim plugins for 18.03
Date: Mon, 12 Mar 2018 13:03:19 +0000
Message-ID: <36860.c372301905@nixpkgs.nixlore.dev>
In-Reply-To: <36860@nixpkgs.nixlore.dev>
References: <36860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36860#issuecomment-372301905
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36860&attempt_id=3b078f26-52a5-41c6-acaf-e57e873032c0)

Attempted: vimPlugins.LanguageClient-neovim

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/5bq0nrbcc12myigyfdb7lgwqc731bb0v-vimplugin-LanguageClient-neovim-2018-03-06
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/5bq0nrbcc12myigyfdb7lgwqc731bb0v-vimplugin-LanguageClient-neovim-2018-03-06
/nix/store/5bq0nrbcc12myigyfdb7lgwqc731bb0v-vimplugin-LanguageClient-neovim-2018-03-06/share/vim-plugins/LanguageClient-neovim/wrapper-server.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/5bq0nrbcc12myigyfdb7lgwqc731bb0v-vimplugin-LanguageClient-neovim-2018-03-06/share/vim-plugins/LanguageClient-neovim/tests/test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/5bq0nrbcc12myigyfdb7lgwqc731bb0v-vimplugin-LanguageClient-neovim-2018-03-06/share/vim-plugins/LanguageClient-neovim/install.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/5bq0nrbcc12myigyfdb7lgwqc731bb0v-vimplugin-LanguageClient-neovim-2018-03-06/share/vim-plugins/LanguageClient-neovim/ci/script.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/5bq0nrbcc12myigyfdb7lgwqc731bb0v-vimplugin-LanguageClient-neovim-2018-03-06/share/vim-plugins/LanguageClient-neovim/ci/release-hook.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/5bq0nrbcc12myigyfdb7lgwqc731bb0v-vimplugin-LanguageClient-neovim-2018-03-06...
/nix/store/5bq0nrbcc12myigyfdb7lgwqc731bb0v-vimplugin-LanguageClient-neovim-2018-03-06
```
