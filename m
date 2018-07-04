From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: v8.1.0001 -> v8.1.0146
Date: Wed, 04 Jul 2018 00:52:00 +0000
Message-ID: <42959.c402331320@nixpkgs.nixlore.dev>
In-Reply-To: <42959@nixpkgs.nixlore.dev>
References: <42959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42959#issuecomment-402331320
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42959&attempt_id=23b1ad4b-c9a1-4e6f-9692-955d6a213ebe)

Attempted: vim

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/ca6h1m4qbr1cnppxikp9nrip143idlzl-vim-8.1.0146/bin
patching script interpreter paths in /nix/store/ca6h1m4qbr1cnppxikp9nrip143idlzl-vim-8.1.0146
/nix/store/ca6h1m4qbr1cnppxikp9nrip143idlzl-vim-8.1.0146/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/ca6h1m4qbr1cnppxikp9nrip143idlzl-vim-8.1.0146/share/vim/vim81/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/ca6h1m4qbr1cnppxikp9nrip143idlzl-vim-8.1.0146/share/vim/vim81/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/ca6h1m4qbr1cnppxikp9nrip143idlzl-vim-8.1.0146/share/vim/vim81/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/ca6h1m4qbr1cnppxikp9nrip143idlzl-vim-8.1.0146/share/vim/vim81/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/ca6h1m4qbr1cnppxikp9nrip143idlzl-vim-8.1.0146
```
