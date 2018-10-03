From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 8.1.0348 -> 8.1.0450
Date: Wed, 03 Oct 2018 09:14:27 +0000
Message-ID: <47725.c426566378@nixpkgs.nixlore.dev>
In-Reply-To: <47725@nixpkgs.nixlore.dev>
References: <47725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47725#issuecomment-426566378
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47725&attempt_id=fcf5e2a5-f509-41a8-911b-3b6ee58f3842)

Attempted: vim

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/2ms97fy11w38aqfmpcl691nz61v2bx51-vim-8.1.0450
/nix/store/2ms97fy11w38aqfmpcl691nz61v2bx51-vim-8.1.0450/share/vim/vim81/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/2ms97fy11w38aqfmpcl691nz61v2bx51-vim-8.1.0450/share/vim/vim81/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/2ms97fy11w38aqfmpcl691nz61v2bx51-vim-8.1.0450/share/vim/vim81/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/2ms97fy11w38aqfmpcl691nz61v2bx51-vim-8.1.0450/share/vim/vim81/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/2ms97fy11w38aqfmpcl691nz61v2bx51-vim-8.1.0450/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/2ms97fy11w38aqfmpcl691nz61v2bx51-vim-8.1.0450...
/nix/store/2ms97fy11w38aqfmpcl691nz61v2bx51-vim-8.1.0450
```
