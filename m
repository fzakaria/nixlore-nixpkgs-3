From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 8.0.1451 -> 8.0.1605
Date: Sat, 17 Mar 2018 13:01:09 +0000
Message-ID: <37244.c373918381@nixpkgs.nixlore.dev>
In-Reply-To: <37244@nixpkgs.nixlore.dev>
References: <37244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37244#issuecomment-373918381
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37244&attempt_id=0e1f9722-5851-48a0-987f-4d194e5477c2)

Attempted: vim

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/hjcjxzrhgx6cg8s6bkkfmcnfw4bp14ks-vim-8.0.1605
/nix/store/hjcjxzrhgx6cg8s6bkkfmcnfw4bp14ks-vim-8.0.1605/share/vim/vim80/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/hjcjxzrhgx6cg8s6bkkfmcnfw4bp14ks-vim-8.0.1605/share/vim/vim80/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/hjcjxzrhgx6cg8s6bkkfmcnfw4bp14ks-vim-8.0.1605/share/vim/vim80/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/hjcjxzrhgx6cg8s6bkkfmcnfw4bp14ks-vim-8.0.1605/share/vim/vim80/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/hjcjxzrhgx6cg8s6bkkfmcnfw4bp14ks-vim-8.0.1605/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/hjcjxzrhgx6cg8s6bkkfmcnfw4bp14ks-vim-8.0.1605...
/nix/store/hjcjxzrhgx6cg8s6bkkfmcnfw4bp14ks-vim-8.0.1605
```
