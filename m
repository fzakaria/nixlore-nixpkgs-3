From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 8.0.1605 -> 8.0.1655
Date: Fri, 30 Mar 2018 16:15:48 +0000
Message-ID: <38126.c377560365@nixpkgs.nixlore.dev>
In-Reply-To: <38126@nixpkgs.nixlore.dev>
References: <38126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38126#issuecomment-377560365
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38126&attempt_id=6ec7074a-cf39-49fe-a466-5867a8fb4c44)

Attempted: vim

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/j6w96w36f0naab7fffqri1cmspaa3mnb-vim-8.0.1655
/nix/store/j6w96w36f0naab7fffqri1cmspaa3mnb-vim-8.0.1655/share/vim/vim80/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
basename: invalid option -- 'w'
/nix/store/j6w96w36f0naab7fffqri1cmspaa3mnb-vim-8.0.1655
Try 'basename --help' for more information.
/nix/store/j6w96w36f0naab7fffqri1cmspaa3mnb-vim-8.0.1655/share/vim/vim80/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/j6w96w36f0naab7fffqri1cmspaa3mnb-vim-8.0.1655/share/vim/vim80/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/j6w96w36f0naab7fffqri1cmspaa3mnb-vim-8.0.1655/share/vim/vim80/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/j6w96w36f0naab7fffqri1cmspaa3mnb-vim-8.0.1655/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-vim-8.0.1655.drv-0 in /nix/store/j6w96w36f0naab7fffqri1cmspaa3mnb-vim-8.0.1655...
```
