From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update vim plugins for 18.03
Date: Mon, 12 Mar 2018 12:53:08 +0000
Message-ID: <36860.c372299150@nixpkgs.nixlore.dev>
In-Reply-To: <36860@nixpkgs.nixlore.dev>
References: <36860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36860#issuecomment-372299150
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36860&attempt_id=6e7df973-5f9a-4d50-9919-bad8abb2401e)

Attempted: vimPlugins.LanguageClient-neovim

Partial log (click to expand)
```
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/k1mzqnnrv5lhks1ig3pqmvkj916k5gad-vimplugin-LanguageClient-neovim-2018-03-06
/nix/store/k1mzqnnrv5lhks1ig3pqmvkj916k5gad-vimplugin-LanguageClient-neovim-2018-03-06/share/vim-plugins/LanguageClient-neovim/ci/release-hook.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/k1mzqnnrv5lhks1ig3pqmvkj916k5gad-vimplugin-LanguageClient-neovim-2018-03-06/share/vim-plugins/LanguageClient-neovim/ci/script.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/k1mzqnnrv5lhks1ig3pqmvkj916k5gad-vimplugin-LanguageClient-neovim-2018-03-06/share/vim-plugins/LanguageClient-neovim/install.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/k1mzqnnrv5lhks1ig3pqmvkj916k5gad-vimplugin-LanguageClient-neovim-2018-03-06/share/vim-plugins/LanguageClient-neovim/tests/test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/k1mzqnnrv5lhks1ig3pqmvkj916k5gad-vimplugin-LanguageClient-neovim-2018-03-06/share/vim-plugins/LanguageClient-neovim/wrapper-server.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/k1mzqnnrv5lhks1ig3pqmvkj916k5gad-vimplugin-LanguageClient-neovim-2018-03-06
```
