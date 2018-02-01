From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 8.0.1428 -> 8.0.1451
Date: Thu, 01 Feb 2018 16:00:49 +0000
Message-ID: <34495.c362311627@nixpkgs.nixlore.dev>
In-Reply-To: <34495@nixpkgs.nixlore.dev>
References: <34495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34495#issuecomment-362311627
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34495&attempt_id=none)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/nvhywaxnzcyvs80lw954ymc64zaq0l3f-vim-8.0.1451/bin
patching script interpreter paths in /nix/store/nvhywaxnzcyvs80lw954ymc64zaq0l3f-vim-8.0.1451
/nix/store/nvhywaxnzcyvs80lw954ymc64zaq0l3f-vim-8.0.1451/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/sh"
/nix/store/nvhywaxnzcyvs80lw954ymc64zaq0l3f-vim-8.0.1451/share/vim/vim80/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/nvhywaxnzcyvs80lw954ymc64zaq0l3f-vim-8.0.1451/share/vim/vim80/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/sh"
/nix/store/nvhywaxnzcyvs80lw954ymc64zaq0l3f-vim-8.0.1451/share/vim/vim80/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/sh"
/nix/store/nvhywaxnzcyvs80lw954ymc64zaq0l3f-vim-8.0.1451/share/vim/vim80/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/sh"
/nix/store/nvhywaxnzcyvs80lw954ymc64zaq0l3f-vim-8.0.1451
```
