From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 8.1.0450 -> 8.1.0490
Date: Tue, 23 Oct 2018 14:06:31 +0000
Message-ID: <48880.c432261243@nixpkgs.nixlore.dev>
In-Reply-To: <48880@nixpkgs.nixlore.dev>
References: <48880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48880#issuecomment-432261243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48880&attempt_id=c945605f-9357-4fb4-8f00-c27131d852ec)

Attempted: vim

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/l906jaxpciycm6ir69kw01q53a4s13x3-vim-8.1.0490/bin
patching script interpreter paths in /nix/store/l906jaxpciycm6ir69kw01q53a4s13x3-vim-8.1.0490
/nix/store/l906jaxpciycm6ir69kw01q53a4s13x3-vim-8.1.0490/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/l906jaxpciycm6ir69kw01q53a4s13x3-vim-8.1.0490/share/vim/vim81/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/l906jaxpciycm6ir69kw01q53a4s13x3-vim-8.1.0490/share/vim/vim81/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/l906jaxpciycm6ir69kw01q53a4s13x3-vim-8.1.0490/share/vim/vim81/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/l906jaxpciycm6ir69kw01q53a4s13x3-vim-8.1.0490/share/vim/vim81/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/l906jaxpciycm6ir69kw01q53a4s13x3-vim-8.1.0490
```
