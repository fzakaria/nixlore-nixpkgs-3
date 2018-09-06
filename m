From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 8.1.0146 -> 8.1.0348
Date: Thu, 06 Sep 2018 18:35:29 +0000
Message-ID: <46181.c419197940@nixpkgs.nixlore.dev>
In-Reply-To: <46181@nixpkgs.nixlore.dev>
References: <46181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46181#issuecomment-419197940
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46181&attempt_id=c1569b55-fb97-4fef-b23d-20b8ed4748bf)

Attempted: vim

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/7za8b2w2r5p0dwpv23x7cak7xhc6jarc-vim-8.1.0348/bin
patching script interpreter paths in /nix/store/7za8b2w2r5p0dwpv23x7cak7xhc6jarc-vim-8.1.0348
/nix/store/7za8b2w2r5p0dwpv23x7cak7xhc6jarc-vim-8.1.0348/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/7za8b2w2r5p0dwpv23x7cak7xhc6jarc-vim-8.1.0348/share/vim/vim81/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/7za8b2w2r5p0dwpv23x7cak7xhc6jarc-vim-8.1.0348/share/vim/vim81/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/7za8b2w2r5p0dwpv23x7cak7xhc6jarc-vim-8.1.0348/share/vim/vim81/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/7za8b2w2r5p0dwpv23x7cak7xhc6jarc-vim-8.1.0348/share/vim/vim81/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/7za8b2w2r5p0dwpv23x7cak7xhc6jarc-vim-8.1.0348...
```
