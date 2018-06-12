From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: 0.2.2 -> 0.3.0
Date: Tue, 12 Jun 2018 09:20:21 +0000
Message-ID: <41873.c396524253@nixpkgs.nixlore.dev>
In-Reply-To: <41873@nixpkgs.nixlore.dev>
References: <41873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41873#issuecomment-396524253
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41873&attempt_id=b037c6fb-6ab6-47ef-b139-358bbc39269e)

Attempted: neovim

Partial log (click to expand)
```
-- Installing: /nix/store/89yf0hjfzgjmnjfa2kinz9cxxyih3m6k-neovim-unwrapped-0.3.0/share/nvim/runtime/tutor/tutor.tutor
-- Installing: /nix/store/89yf0hjfzgjmnjfa2kinz9cxxyih3m6k-neovim-unwrapped-0.3.0/share/nvim/runtime/tutor/en/vim-01-beginner.tutor.json
-- Installing: /nix/store/89yf0hjfzgjmnjfa2kinz9cxxyih3m6k-neovim-unwrapped-0.3.0/share/nvim/runtime/tutor/tutor.tutor.json
post-installation fixup
gzipping man pages under /nix/store/89yf0hjfzgjmnjfa2kinz9cxxyih3m6k-neovim-unwrapped-0.3.0/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/89yf0hjfzgjmnjfa2kinz9cxxyih3m6k-neovim-unwrapped-0.3.0/bin
patching script interpreter paths in /nix/store/89yf0hjfzgjmnjfa2kinz9cxxyih3m6k-neovim-unwrapped-0.3.0
/nix/store/89yf0hjfzgjmnjfa2kinz9cxxyih3m6k-neovim-unwrapped-0.3.0/share/nvim/runtime/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/sh"
building '/nix/store/pz6mdx1y12cxc5h2rp1pcck4k4hpln9s-neovim-0.3.0.drv'...
```
