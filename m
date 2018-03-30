From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 8.0.1605 -> 8.0.1655
Date: Fri, 30 Mar 2018 16:31:45 +0000
Message-ID: <38126.c377564043@nixpkgs.nixlore.dev>
In-Reply-To: <38126@nixpkgs.nixlore.dev>
References: <38126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38126#issuecomment-377564043
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38126&attempt_id=75d3e124-2ea9-487c-ac62-adb80162e8bd)

Attempted: vim

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/gymrl4az82sjapa50nz4rj1zxd79zjxh-vim-8.0.1655
/nix/store/gymrl4az82sjapa50nz4rj1zxd79zjxh-vim-8.0.1655/share/vim/vim80/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/gymrl4az82sjapa50nz4rj1zxd79zjxh-vim-8.0.1655/share/vim/vim80/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/gymrl4az82sjapa50nz4rj1zxd79zjxh-vim-8.0.1655/share/vim/vim80/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/gymrl4az82sjapa50nz4rj1zxd79zjxh-vim-8.0.1655/share/vim/vim80/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/gymrl4az82sjapa50nz4rj1zxd79zjxh-vim-8.0.1655/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/gymrl4az82sjapa50nz4rj1zxd79zjxh-vim-8.0.1655...
/nix/store/gymrl4az82sjapa50nz4rj1zxd79zjxh-vim-8.0.1655
```
