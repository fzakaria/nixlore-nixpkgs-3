From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 8.1.0146 -> 8.1.0348
Date: Thu, 06 Sep 2018 18:36:11 +0000
Message-ID: <46181.c419198163@nixpkgs.nixlore.dev>
In-Reply-To: <46181@nixpkgs.nixlore.dev>
References: <46181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46181#issuecomment-419198163
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46181&attempt_id=521efda1-c36f-41d6-9250-525ff3c1deaa)

Attempted: vim

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/x8rbd3fakrhidqnywgbc3rvsnyiy165m-vim-8.1.0348
/nix/store/x8rbd3fakrhidqnywgbc3rvsnyiy165m-vim-8.1.0348/share/vim/vim81/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/x8rbd3fakrhidqnywgbc3rvsnyiy165m-vim-8.1.0348/share/vim/vim81/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/x8rbd3fakrhidqnywgbc3rvsnyiy165m-vim-8.1.0348/share/vim/vim81/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/x8rbd3fakrhidqnywgbc3rvsnyiy165m-vim-8.1.0348/share/vim/vim81/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/x8rbd3fakrhidqnywgbc3rvsnyiy165m-vim-8.1.0348/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/x8rbd3fakrhidqnywgbc3rvsnyiy165m-vim-8.1.0348...
/nix/store/x8rbd3fakrhidqnywgbc3rvsnyiy165m-vim-8.1.0348
```
