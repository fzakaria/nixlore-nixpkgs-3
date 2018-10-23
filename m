From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocode: 2018-07-27 -> 2018-10-22
Date: Tue, 23 Oct 2018 09:32:18 +0000
Message-ID: <48832.c432172256@nixpkgs.nixlore.dev>
In-Reply-To: <48832@nixpkgs.nixlore.dev>
References: <48832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48832#issuecomment-432172256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48832&attempt_id=744f9f7b-ca7f-4491-b4c3-1ae1127b75fe)

Attempted: ycmd, vimPlugins.youcompleteme

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h77pn3cd7grypnmc3vn28hsn67amd20m-vimplugin-youcompleteme-2018-09-20
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/h77pn3cd7grypnmc3vn28hsn67amd20m-vimplugin-youcompleteme-2018-09-20
/nix/store/h77pn3cd7grypnmc3vn28hsn67amd20m-vimplugin-youcompleteme-2018-09-20/share/vim-plugins/youcompleteme/install.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/h77pn3cd7grypnmc3vn28hsn67amd20m-vimplugin-youcompleteme-2018-09-20/share/vim-plugins/youcompleteme/print_todos.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/h77pn3cd7grypnmc3vn28hsn67amd20m-vimplugin-youcompleteme-2018-09-20/share/vim-plugins/youcompleteme/.circleci/install_dependencies.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/h77pn3cd7grypnmc3vn28hsn67amd20m-vimplugin-youcompleteme-2018-09-20...
/nix/store/yj9dhjxxc3413gckc3nl0pv7gfzwm0gx-ycmd-2018-09-20
/nix/store/h77pn3cd7grypnmc3vn28hsn67amd20m-vimplugin-youcompleteme-2018-09-20
```
