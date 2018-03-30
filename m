From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 8.0.1605 -> 8.0.1655
Date: Fri, 30 Mar 2018 16:16:37 +0000
Message-ID: <38126.c377560545@nixpkgs.nixlore.dev>
In-Reply-To: <38126@nixpkgs.nixlore.dev>
References: <38126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38126#issuecomment-377560545
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38126&attempt_id=bb6815c2-9cdc-45c8-8c58-be752b659a82)

Attempted: vim

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/4rrcl3ddmb8abzcalp4b9diq8mb65qga-vim-8.0.1655
/nix/store/4rrcl3ddmb8abzcalp4b9diq8mb65qga-vim-8.0.1655/share/vim/vim80/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/4rrcl3ddmb8abzcalp4b9diq8mb65qga-vim-8.0.1655/share/vim/vim80/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/4rrcl3ddmb8abzcalp4b9diq8mb65qga-vim-8.0.1655/share/vim/vim80/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/4rrcl3ddmb8abzcalp4b9diq8mb65qga-vim-8.0.1655/share/vim/vim80/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/4rrcl3ddmb8abzcalp4b9diq8mb65qga-vim-8.0.1655/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/4rrcl3ddmb8abzcalp4b9diq8mb65qga-vim-8.0.1655...
/nix/store/4rrcl3ddmb8abzcalp4b9diq8mb65qga-vim-8.0.1655
```
