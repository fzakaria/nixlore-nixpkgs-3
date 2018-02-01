From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses6: 20171125 -> 6.1
Date: Thu, 01 Feb 2018 06:27:09 +0000
Message-ID: <34477.c362171246@nixpkgs.nixlore.dev>
In-Reply-To: <34477@nixpkgs.nixlore.dev>
References: <34477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34477#issuecomment-362171246
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34477&attempt_id=none)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/mmwh9zaz40b0wk1jilag38qw33g9f8pf-vim-8.0.1428/bin 
patching script interpreter paths in /nix/store/mmwh9zaz40b0wk1jilag38qw33g9f8pf-vim-8.0.1428
/nix/store/mmwh9zaz40b0wk1jilag38qw33g9f8pf-vim-8.0.1428/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/mmwh9zaz40b0wk1jilag38qw33g9f8pf-vim-8.0.1428/share/vim/vim80/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/mmwh9zaz40b0wk1jilag38qw33g9f8pf-vim-8.0.1428/share/vim/vim80/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/mmwh9zaz40b0wk1jilag38qw33g9f8pf-vim-8.0.1428/share/vim/vim80/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/mmwh9zaz40b0wk1jilag38qw33g9f8pf-vim-8.0.1428/share/vim/vim80/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-vim-8.0.1428.drv-0 in /nix/store/mmwh9zaz40b0wk1jilag38qw33g9f8pf-vim-8.0.1428...
```
