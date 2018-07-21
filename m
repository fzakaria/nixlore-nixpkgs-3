From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qvim, vim_configurable: get rid of composableDerivation
Date: Sat, 21 Jul 2018 12:08:05 +0000
Message-ID: <43886.c406792317@nixpkgs.nixlore.dev>
In-Reply-To: <43886@nixpkgs.nixlore.dev>
References: <43886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43886#issuecomment-406792317
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43886&attempt_id=9ef55540-c7c0-4514-bca1-161bf8012e83)

Attempted: vim_configurable

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/rdg9y2b5wqpqsi503idf5bfnq2665vsd-vim_configurable-8.1.0146
/nix/store/rdg9y2b5wqpqsi503idf5bfnq2665vsd-vim_configurable-8.1.0146/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
/nix/store/rdg9y2b5wqpqsi503idf5bfnq2665vsd-vim_configurable-8.1.0146/share/vim/vim81/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
/nix/store/rdg9y2b5wqpqsi503idf5bfnq2665vsd-vim_configurable-8.1.0146/share/vim/vim81/tools/demoserver.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/rr41xvzb7jsvbzh35waxmzhj2bbipgad-python-2.7.15/bin/python"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/rdg9y2b5wqpqsi503idf5bfnq2665vsd-vim_configurable-8.1.0146/share/vim/vim81/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
/nix/store/rdg9y2b5wqpqsi503idf5bfnq2665vsd-vim_configurable-8.1.0146/share/vim/vim81/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
/nix/store/rdg9y2b5wqpqsi503idf5bfnq2665vsd-vim_configurable-8.1.0146/share/vim/vim81/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
/nix/store/rdg9y2b5wqpqsi503idf5bfnq2665vsd-vim_configurable-8.1.0146
```
