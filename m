From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ycmd: 2017-11-05 -> 2018-06-14
Date: Sun, 17 Jun 2018 22:01:23 +0000
Message-ID: <42080.c397909443@nixpkgs.nixlore.dev>
In-Reply-To: <42080@nixpkgs.nixlore.dev>
References: <42080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42080#issuecomment-397909443
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42080&attempt_id=6ef1d61f-943b-4567-9d28-4d71534d55dc)

Attempted: vimPlugins.youcompleteme

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2lmck92ddyxqi5ikm2skmwmbq5x6aknz-vimplugin-youcompleteme-2018-04-16
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2lmck92ddyxqi5ikm2skmwmbq5x6aknz-vimplugin-youcompleteme-2018-04-16
/nix/store/2lmck92ddyxqi5ikm2skmwmbq5x6aknz-vimplugin-youcompleteme-2018-04-16/share/vim-plugins/youcompleteme/install.sh: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
/nix/store/2lmck92ddyxqi5ikm2skmwmbq5x6aknz-vimplugin-youcompleteme-2018-04-16/share/vim-plugins/youcompleteme/print_todos.sh: interpreter directive changed from "/bin/bash" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash"
/nix/store/2lmck92ddyxqi5ikm2skmwmbq5x6aknz-vimplugin-youcompleteme-2018-04-16/share/vim-plugins/youcompleteme/.circleci/install_dependencies.sh: interpreter directive changed from "/bin/bash" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/2lmck92ddyxqi5ikm2skmwmbq5x6aknz-vimplugin-youcompleteme-2018-04-16...
/nix/store/2lmck92ddyxqi5ikm2skmwmbq5x6aknz-vimplugin-youcompleteme-2018-04-16
```
