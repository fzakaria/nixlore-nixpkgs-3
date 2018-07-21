From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: 0.3.0 -> 0.3.1
Date: Sat, 21 Jul 2018 21:38:10 +0000
Message-ID: <43925.c406824999@nixpkgs.nixlore.dev>
In-Reply-To: <43925@nixpkgs.nixlore.dev>
References: <43925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43925#issuecomment-406824999
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43925&attempt_id=d688f43c-f370-4dcf-babe-a294c6f61da2)

Attempted: neovim-unwrapped

Partial log (click to expand)
```
-- Installing: /nix/store/bjhmpfg6s161fyl0jyi4lyk6wkl0srri-neovim-unwrapped-0.3.1/share/nvim/runtime/tutor/tutor.tutor.json
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bjhmpfg6s161fyl0jyi4lyk6wkl0srri-neovim-unwrapped-0.3.1
shrinking /nix/store/bjhmpfg6s161fyl0jyi4lyk6wkl0srri-neovim-unwrapped-0.3.1/bin/nvim
gzipping man pages under /nix/store/bjhmpfg6s161fyl0jyi4lyk6wkl0srri-neovim-unwrapped-0.3.1/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bjhmpfg6s161fyl0jyi4lyk6wkl0srri-neovim-unwrapped-0.3.1/bin
patching script interpreter paths in /nix/store/bjhmpfg6s161fyl0jyi4lyk6wkl0srri-neovim-unwrapped-0.3.1
/nix/store/bjhmpfg6s161fyl0jyi4lyk6wkl0srri-neovim-unwrapped-0.3.1/share/nvim/runtime/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/bjhmpfg6s161fyl0jyi4lyk6wkl0srri-neovim-unwrapped-0.3.1...
```
