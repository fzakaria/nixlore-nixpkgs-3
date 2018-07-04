From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: v8.1.0001 -> v8.1.0146
Date: Wed, 04 Jul 2018 00:51:44 +0000
Message-ID: <42959.c402331290@nixpkgs.nixlore.dev>
In-Reply-To: <42959@nixpkgs.nixlore.dev>
References: <42959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42959#issuecomment-402331290
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42959&attempt_id=e919f673-0cc1-4322-8be6-ad05e7590c26)

Attempted: vim

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/ffgisjr6anrs0ll37i9ba66hv3xx4aqd-vim-8.1.0146
/nix/store/ffgisjr6anrs0ll37i9ba66hv3xx4aqd-vim-8.1.0146/share/vim/vim81/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/ffgisjr6anrs0ll37i9ba66hv3xx4aqd-vim-8.1.0146/share/vim/vim81/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/ffgisjr6anrs0ll37i9ba66hv3xx4aqd-vim-8.1.0146/share/vim/vim81/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/ffgisjr6anrs0ll37i9ba66hv3xx4aqd-vim-8.1.0146/share/vim/vim81/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/ffgisjr6anrs0ll37i9ba66hv3xx4aqd-vim-8.1.0146/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ffgisjr6anrs0ll37i9ba66hv3xx4aqd-vim-8.1.0146...
/nix/store/ffgisjr6anrs0ll37i9ba66hv3xx4aqd-vim-8.1.0146
```
