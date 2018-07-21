From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: 0.3.0 -> 0.3.1
Date: Sat, 21 Jul 2018 23:05:45 +0000
Message-ID: <43925.c406828975@nixpkgs.nixlore.dev>
In-Reply-To: <43925@nixpkgs.nixlore.dev>
References: <43925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43925#issuecomment-406828975
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43925&attempt_id=66e5c4a1-8d10-465a-ab4c-332c7adeffd5)

Attempted: neovim-unwrapped

Partial log (click to expand)
```
-- Installing: /nix/store/l7lbc65v7789sxnck26bk919xvb6ljnk-neovim-unwrapped-0.3.1/share/nvim/runtime/tutor/en/vim-01-beginner.tutor
-- Installing: /nix/store/l7lbc65v7789sxnck26bk919xvb6ljnk-neovim-unwrapped-0.3.1/share/nvim/runtime/tutor/tutor.tutor
-- Installing: /nix/store/l7lbc65v7789sxnck26bk919xvb6ljnk-neovim-unwrapped-0.3.1/share/nvim/runtime/tutor/en/vim-01-beginner.tutor.json
-- Installing: /nix/store/l7lbc65v7789sxnck26bk919xvb6ljnk-neovim-unwrapped-0.3.1/share/nvim/runtime/tutor/tutor.tutor.json
post-installation fixup
gzipping man pages under /nix/store/l7lbc65v7789sxnck26bk919xvb6ljnk-neovim-unwrapped-0.3.1/share/man/
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l7lbc65v7789sxnck26bk919xvb6ljnk-neovim-unwrapped-0.3.1/bin
patching script interpreter paths in /nix/store/l7lbc65v7789sxnck26bk919xvb6ljnk-neovim-unwrapped-0.3.1
/nix/store/l7lbc65v7789sxnck26bk919xvb6ljnk-neovim-unwrapped-0.3.1/share/nvim/runtime/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
```
