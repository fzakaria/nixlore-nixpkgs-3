From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 8.0.1428 -> 8.0.1451
Date: Thu, 01 Feb 2018 16:00:22 +0000
Message-ID: <34495.c362311478@nixpkgs.nixlore.dev>
In-Reply-To: <34495@nixpkgs.nixlore.dev>
References: <34495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34495#issuecomment-362311478
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34495&attempt_id=none)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/991n1fl67zsvqpy9fs3vykhwx3szlanx-vim-8.0.1451
/nix/store/991n1fl67zsvqpy9fs3vykhwx3szlanx-vim-8.0.1451/share/vim/vim80/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/sh"
/nix/store/991n1fl67zsvqpy9fs3vykhwx3szlanx-vim-8.0.1451/share/vim/vim80/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/sh"
/nix/store/991n1fl67zsvqpy9fs3vykhwx3szlanx-vim-8.0.1451/share/vim/vim80/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/991n1fl67zsvqpy9fs3vykhwx3szlanx-vim-8.0.1451/share/vim/vim80/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/sh"
/nix/store/991n1fl67zsvqpy9fs3vykhwx3szlanx-vim-8.0.1451/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/991n1fl67zsvqpy9fs3vykhwx3szlanx-vim-8.0.1451...
/nix/store/991n1fl67zsvqpy9fs3vykhwx3szlanx-vim-8.0.1451
```
