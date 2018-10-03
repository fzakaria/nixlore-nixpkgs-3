From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 8.1.0348 -> 8.1.0450
Date: Wed, 03 Oct 2018 09:14:28 +0000
Message-ID: <47725.c426566383@nixpkgs.nixlore.dev>
In-Reply-To: <47725@nixpkgs.nixlore.dev>
References: <47725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47725#issuecomment-426566383
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47725&attempt_id=1bf4d367-7303-4843-928a-09f73d27f956)

Attempted: vim

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/9nlsf7mgk4h93rsk2nax60wcw3ybvx12-vim-8.1.0450
/nix/store/9nlsf7mgk4h93rsk2nax60wcw3ybvx12-vim-8.1.0450/share/vim/vim81/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/9nlsf7mgk4h93rsk2nax60wcw3ybvx12-vim-8.1.0450/share/vim/vim81/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/9nlsf7mgk4h93rsk2nax60wcw3ybvx12-vim-8.1.0450/share/vim/vim81/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/9nlsf7mgk4h93rsk2nax60wcw3ybvx12-vim-8.1.0450/share/vim/vim81/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/9nlsf7mgk4h93rsk2nax60wcw3ybvx12-vim-8.1.0450/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/9nlsf7mgk4h93rsk2nax60wcw3ybvx12-vim-8.1.0450...
/nix/store/9nlsf7mgk4h93rsk2nax60wcw3ybvx12-vim-8.1.0450
```
