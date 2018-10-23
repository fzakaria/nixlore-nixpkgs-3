From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 8.1.0450 -> 8.1.0490
Date: Tue, 23 Oct 2018 14:04:11 +0000
Message-ID: <48880.c432260300@nixpkgs.nixlore.dev>
In-Reply-To: <48880@nixpkgs.nixlore.dev>
References: <48880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48880#issuecomment-432260300
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48880&attempt_id=27750ebd-3ec8-4d65-a20f-ee877d36439f)

Attempted: vim

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/004qkskyals3hc6yy6y6c6wvi0vxzvcb-vim-8.1.0490
/nix/store/004qkskyals3hc6yy6y6c6wvi0vxzvcb-vim-8.1.0490/share/vim/vim81/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/004qkskyals3hc6yy6y6c6wvi0vxzvcb-vim-8.1.0490/share/vim/vim81/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/004qkskyals3hc6yy6y6c6wvi0vxzvcb-vim-8.1.0490/share/vim/vim81/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/004qkskyals3hc6yy6y6c6wvi0vxzvcb-vim-8.1.0490/share/vim/vim81/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/004qkskyals3hc6yy6y6c6wvi0vxzvcb-vim-8.1.0490/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/004qkskyals3hc6yy6y6c6wvi0vxzvcb-vim-8.1.0490...
/nix/store/004qkskyals3hc6yy6y6c6wvi0vxzvcb-vim-8.1.0490
```
