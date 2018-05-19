From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 8.0.1655 -> 8.1.0001
Date: Sat, 19 May 2018 04:46:42 +0000
Message-ID: <40750.c390378721@nixpkgs.nixlore.dev>
In-Reply-To: <40750@nixpkgs.nixlore.dev>
References: <40750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40750#issuecomment-390378721
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40750&attempt_id=3a8b7348-5175-430e-931a-c446d42b83ac)

Attempted: vim

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/17cjkf1h29rdps1fd10yva3x70lf2614-vim-8.1.0001
/nix/store/17cjkf1h29rdps1fd10yva3x70lf2614-vim-8.1.0001/share/vim/vim81/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/17cjkf1h29rdps1fd10yva3x70lf2614-vim-8.1.0001/share/vim/vim81/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/17cjkf1h29rdps1fd10yva3x70lf2614-vim-8.1.0001/share/vim/vim81/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/17cjkf1h29rdps1fd10yva3x70lf2614-vim-8.1.0001/share/vim/vim81/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/17cjkf1h29rdps1fd10yva3x70lf2614-vim-8.1.0001/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/17cjkf1h29rdps1fd10yva3x70lf2614-vim-8.1.0001...
/nix/store/17cjkf1h29rdps1fd10yva3x70lf2614-vim-8.1.0001
```
