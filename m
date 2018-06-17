From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ycmd: 2017-11-05 -> 2018-06-14
Date: Sun, 17 Jun 2018 22:08:33 +0000
Message-ID: <42080.c397909804@nixpkgs.nixlore.dev>
In-Reply-To: <42080@nixpkgs.nixlore.dev>
References: <42080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42080#issuecomment-397909804
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42080&attempt_id=e4e8c1a9-1016-40de-8f73-8e23db9671e1)

Attempted: vimPlugins.youcompleteme

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lcbdvxchh7m192ddw9wywshl315q797m-vimplugin-youcompleteme-2018-04-16
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/lcbdvxchh7m192ddw9wywshl315q797m-vimplugin-youcompleteme-2018-04-16
/nix/store/lcbdvxchh7m192ddw9wywshl315q797m-vimplugin-youcompleteme-2018-04-16/share/vim-plugins/youcompleteme/print_todos.sh: interpreter directive changed from "/bin/bash" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/bash"
/nix/store/lcbdvxchh7m192ddw9wywshl315q797m-vimplugin-youcompleteme-2018-04-16/share/vim-plugins/youcompleteme/install.sh: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
/nix/store/lcbdvxchh7m192ddw9wywshl315q797m-vimplugin-youcompleteme-2018-04-16/share/vim-plugins/youcompleteme/.circleci/install_dependencies.sh: interpreter directive changed from "/bin/bash" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/lcbdvxchh7m192ddw9wywshl315q797m-vimplugin-youcompleteme-2018-04-16...
/nix/store/lcbdvxchh7m192ddw9wywshl315q797m-vimplugin-youcompleteme-2018-04-16
```
