From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 8.1.0146 -> 8.1.0348
Date: Thu, 06 Sep 2018 18:36:13 +0000
Message-ID: <46181.c419198176@nixpkgs.nixlore.dev>
In-Reply-To: <46181@nixpkgs.nixlore.dev>
References: <46181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46181#issuecomment-419198176
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46181&attempt_id=63a5100f-88c4-4b2e-9839-204b6f7f7c6d)

Attempted: vim

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/hvx2n98h6rl6py7p77bx2jx25n0lpkzv-vim-8.1.0348/bin
patching script interpreter paths in /nix/store/hvx2n98h6rl6py7p77bx2jx25n0lpkzv-vim-8.1.0348
/nix/store/hvx2n98h6rl6py7p77bx2jx25n0lpkzv-vim-8.1.0348/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/hvx2n98h6rl6py7p77bx2jx25n0lpkzv-vim-8.1.0348/share/vim/vim81/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/hvx2n98h6rl6py7p77bx2jx25n0lpkzv-vim-8.1.0348/share/vim/vim81/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/hvx2n98h6rl6py7p77bx2jx25n0lpkzv-vim-8.1.0348/share/vim/vim81/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/hvx2n98h6rl6py7p77bx2jx25n0lpkzv-vim-8.1.0348/share/vim/vim81/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/hvx2n98h6rl6py7p77bx2jx25n0lpkzv-vim-8.1.0348
```
