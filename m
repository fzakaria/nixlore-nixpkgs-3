From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocode: 2018-07-27 -> 2018-10-22
Date: Tue, 23 Oct 2018 09:30:43 +0000
Message-ID: <48832.c432171636@nixpkgs.nixlore.dev>
In-Reply-To: <48832@nixpkgs.nixlore.dev>
References: <48832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48832#issuecomment-432171636
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48832&attempt_id=9809ec5a-289e-4a82-9a79-04a9300120ea)

Attempted: ycmd, vimPlugins.youcompleteme

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xa8mwr041c5gzkp5wj5qfv4fdai68d4b-vimplugin-youcompleteme-2018-09-20
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xa8mwr041c5gzkp5wj5qfv4fdai68d4b-vimplugin-youcompleteme-2018-09-20
/nix/store/xa8mwr041c5gzkp5wj5qfv4fdai68d4b-vimplugin-youcompleteme-2018-09-20/share/vim-plugins/youcompleteme/print_todos.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/xa8mwr041c5gzkp5wj5qfv4fdai68d4b-vimplugin-youcompleteme-2018-09-20/share/vim-plugins/youcompleteme/install.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/xa8mwr041c5gzkp5wj5qfv4fdai68d4b-vimplugin-youcompleteme-2018-09-20/share/vim-plugins/youcompleteme/.circleci/install_dependencies.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/xa8mwr041c5gzkp5wj5qfv4fdai68d4b-vimplugin-youcompleteme-2018-09-20...
/nix/store/8khagzq3hj8qb2z74dl04q83ykxmwc7b-ycmd-2018-09-20
/nix/store/xa8mwr041c5gzkp5wj5qfv4fdai68d4b-vimplugin-youcompleteme-2018-09-20
```
