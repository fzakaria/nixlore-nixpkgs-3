From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 8.1.0490 -> 8.1.0535
Date: Sun, 18 Nov 2018 07:48:26 +0000
Message-ID: <50551.c439674226@nixpkgs.nixlore.dev>
In-Reply-To: <50551@nixpkgs.nixlore.dev>
References: <50551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50551#issuecomment-439674226
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50551&attempt_id=f2f770e6-dcb8-459c-a32f-24552a84b639)

Attempted: vim

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/xw8crg5rwdw1hj64s8af4b4b02y30wmf-vim-8.1.0535
/nix/store/xw8crg5rwdw1hj64s8af4b4b02y30wmf-vim-8.1.0535/share/vim/vim81/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/vg9477j4nafj505cr9agvgndxys7743x-bash-4.4-p23/bin/sh"
/nix/store/xw8crg5rwdw1hj64s8af4b4b02y30wmf-vim-8.1.0535/share/vim/vim81/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/vg9477j4nafj505cr9agvgndxys7743x-bash-4.4-p23/bin/sh"
/nix/store/xw8crg5rwdw1hj64s8af4b4b02y30wmf-vim-8.1.0535/share/vim/vim81/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/vg9477j4nafj505cr9agvgndxys7743x-bash-4.4-p23/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/xw8crg5rwdw1hj64s8af4b4b02y30wmf-vim-8.1.0535/share/vim/vim81/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/vg9477j4nafj505cr9agvgndxys7743x-bash-4.4-p23/bin/sh"
/nix/store/xw8crg5rwdw1hj64s8af4b4b02y30wmf-vim-8.1.0535/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/vg9477j4nafj505cr9agvgndxys7743x-bash-4.4-p23/bin/sh"
checking for references to /build/ in /nix/store/xw8crg5rwdw1hj64s8af4b4b02y30wmf-vim-8.1.0535...
/nix/store/xw8crg5rwdw1hj64s8af4b4b02y30wmf-vim-8.1.0535
```
