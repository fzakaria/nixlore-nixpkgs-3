From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim_configurable: replace default ftNix patch with sources from vim-nix
Date: Tue, 24 Apr 2018 21:16:34 +0000
Message-ID: <39436.c384082796@nixpkgs.nixlore.dev>
In-Reply-To: <39436@nixpkgs.nixlore.dev>
References: <39436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39436#issuecomment-384082796
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39436&attempt_id=d60e813f-8415-480c-a59e-34f158b15d8d)

Attempted: vim_configurable

Partial log (click to expand)
```
/nix/store/vvx3ldfifxls94xd9s0z9s007gqvlqzb-vim_configurable-8.0.1655/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/vvx3ldfifxls94xd9s0z9s007gqvlqzb-vim_configurable-8.0.1655/share/vim/vim80/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/vvx3ldfifxls94xd9s0z9s007gqvlqzb-vim_configurable-8.0.1655/share/vim/vim80/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/vvx3ldfifxls94xd9s0z9s007gqvlqzb-vim_configurable-8.0.1655/share/vim/vim80/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/vvx3ldfifxls94xd9s0z9s007gqvlqzb-vim_configurable-8.0.1655/share/vim/vim80/tools/demoserver.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/pmsj5p5hj9ylj9lnpd0n1vr37m6kl4sa-python-2.7.14/bin/python"
/nix/store/vvx3ldfifxls94xd9s0z9s007gqvlqzb-vim_configurable-8.0.1655/share/vim/vim80/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/vvx3ldfifxls94xd9s0z9s007gqvlqzb-vim_configurable-8.0.1655...
/nix/store/vvx3ldfifxls94xd9s0z9s007gqvlqzb-vim_configurable-8.0.1655
```
