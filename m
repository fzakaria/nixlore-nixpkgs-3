From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ycmd: 2017-11-05 -> 2018-06-14
Date: Sun, 17 Jun 2018 22:05:51 +0000
Message-ID: <42080.c397909660@nixpkgs.nixlore.dev>
In-Reply-To: <42080@nixpkgs.nixlore.dev>
References: <42080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42080#issuecomment-397909660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42080&attempt_id=c0a43fa4-9aea-4158-8751-ff86d58b0bbb)

Attempted: vimPlugins.youcompleteme

Partial log (click to expand)
```
configuring
building
installing
post-installation fixup
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/x302yiy6cwwavh280sh4idy7vyk01clx-vimplugin-youcompleteme-2018-04-16
/nix/store/x302yiy6cwwavh280sh4idy7vyk01clx-vimplugin-youcompleteme-2018-04-16/share/vim-plugins/youcompleteme/install.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/sh"
/nix/store/x302yiy6cwwavh280sh4idy7vyk01clx-vimplugin-youcompleteme-2018-04-16/share/vim-plugins/youcompleteme/print_todos.sh: interpreter directive changed from "/bin/bash" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/bash"
/nix/store/x302yiy6cwwavh280sh4idy7vyk01clx-vimplugin-youcompleteme-2018-04-16/share/vim-plugins/youcompleteme/.circleci/install_dependencies.sh: interpreter directive changed from "/bin/bash" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/bash"
/nix/store/x302yiy6cwwavh280sh4idy7vyk01clx-vimplugin-youcompleteme-2018-04-16
```
