From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 8.0.1451 -> 8.0.1605
Date: Sat, 17 Mar 2018 13:00:53 +0000
Message-ID: <37244.c373918363@nixpkgs.nixlore.dev>
In-Reply-To: <37244@nixpkgs.nixlore.dev>
References: <37244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37244#issuecomment-373918363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37244&attempt_id=dac3dcc6-a846-4bf1-80d7-72962674061f)

Attempted: vim

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/1l7jz12hrc9sjq45x80x7i6wf29xld0g-vim-8.0.1605/bin
patching script interpreter paths in /nix/store/1l7jz12hrc9sjq45x80x7i6wf29xld0g-vim-8.0.1605
/nix/store/1l7jz12hrc9sjq45x80x7i6wf29xld0g-vim-8.0.1605/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/1l7jz12hrc9sjq45x80x7i6wf29xld0g-vim-8.0.1605/share/vim/vim80/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/1l7jz12hrc9sjq45x80x7i6wf29xld0g-vim-8.0.1605/share/vim/vim80/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/1l7jz12hrc9sjq45x80x7i6wf29xld0g-vim-8.0.1605/share/vim/vim80/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/1l7jz12hrc9sjq45x80x7i6wf29xld0g-vim-8.0.1605/share/vim/vim80/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/1l7jz12hrc9sjq45x80x7i6wf29xld0g-vim-8.0.1605
```
