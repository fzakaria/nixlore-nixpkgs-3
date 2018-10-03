From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 8.1.0348 -> 8.1.0450
Date: Wed, 03 Oct 2018 09:15:17 +0000
Message-ID: <47725.c426566596@nixpkgs.nixlore.dev>
In-Reply-To: <47725@nixpkgs.nixlore.dev>
References: <47725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47725#issuecomment-426566596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47725&attempt_id=18dca087-2243-40ae-9bc3-ca27ded42781)

Attempted: vim

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/h6mx0q71hijg934p1bsl1azk4kmfiry0-vim-8.1.0450/bin
patching script interpreter paths in /nix/store/h6mx0q71hijg934p1bsl1azk4kmfiry0-vim-8.1.0450
/nix/store/h6mx0q71hijg934p1bsl1azk4kmfiry0-vim-8.1.0450/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/h6mx0q71hijg934p1bsl1azk4kmfiry0-vim-8.1.0450/share/vim/vim81/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/h6mx0q71hijg934p1bsl1azk4kmfiry0-vim-8.1.0450/share/vim/vim81/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/h6mx0q71hijg934p1bsl1azk4kmfiry0-vim-8.1.0450/share/vim/vim81/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/h6mx0q71hijg934p1bsl1azk4kmfiry0-vim-8.1.0450/share/vim/vim81/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/h6mx0q71hijg934p1bsl1azk4kmfiry0-vim-8.1.0450
```
