From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 8.0.1605 -> 8.0.1655
Date: Fri, 30 Mar 2018 16:28:48 +0000
Message-ID: <38126.c377563367@nixpkgs.nixlore.dev>
In-Reply-To: <38126@nixpkgs.nixlore.dev>
References: <38126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38126#issuecomment-377563367
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38126&attempt_id=3a6410e5-9ac5-4850-89f0-8c7bb184253f)

Attempted: vim

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/0160rh26xg2fl2vc8af5shq198a2gkgc-vim-8.0.1655/bin
patching script interpreter paths in /nix/store/0160rh26xg2fl2vc8af5shq198a2gkgc-vim-8.0.1655
/nix/store/0160rh26xg2fl2vc8af5shq198a2gkgc-vim-8.0.1655/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/0160rh26xg2fl2vc8af5shq198a2gkgc-vim-8.0.1655/share/vim/vim80/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/0160rh26xg2fl2vc8af5shq198a2gkgc-vim-8.0.1655/share/vim/vim80/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/0160rh26xg2fl2vc8af5shq198a2gkgc-vim-8.0.1655/share/vim/vim80/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/0160rh26xg2fl2vc8af5shq198a2gkgc-vim-8.0.1655/share/vim/vim80/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/0160rh26xg2fl2vc8af5shq198a2gkgc-vim-8.0.1655...
```
