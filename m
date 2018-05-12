From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] neovim: fix gperf error on dev-version
Date: Sat, 12 May 2018 21:25:07 +0000
Message-ID: <40400.c388584043@nixpkgs.nixlore.dev>
In-Reply-To: <40400@nixpkgs.nixlore.dev>
References: <40400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40400#issuecomment-388584043
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40400&attempt_id=0cc588ca-8d0d-4201-a4d5-5f1351bdb52a)

Attempted: neovim

Partial log (click to expand)
```
-- Installing: /nix/store/pvnrpqji3k8kh6hayj9w9k1mr7jp9r8d-neovim-unwrapped-0.2.2/share/nvim/runtime/print/prolog.ps
-- Installing: /nix/store/pvnrpqji3k8kh6hayj9w9k1mr7jp9r8d-neovim-unwrapped-0.2.2/share/nvim/runtime/tutor/en/vim-01-beginner.tutor
-- Installing: /nix/store/pvnrpqji3k8kh6hayj9w9k1mr7jp9r8d-neovim-unwrapped-0.2.2/share/nvim/runtime/tutor/tutor.tutor
post-installation fixup
gzipping man pages under /nix/store/pvnrpqji3k8kh6hayj9w9k1mr7jp9r8d-neovim-unwrapped-0.2.2/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pvnrpqji3k8kh6hayj9w9k1mr7jp9r8d-neovim-unwrapped-0.2.2/bin
patching script interpreter paths in /nix/store/pvnrpqji3k8kh6hayj9w9k1mr7jp9r8d-neovim-unwrapped-0.2.2
/nix/store/pvnrpqji3k8kh6hayj9w9k1mr7jp9r8d-neovim-unwrapped-0.2.2/share/nvim/runtime/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
building '/nix/store/gi1klxn98zxbd2vyzv4nwpl89vc4zxsy-neovim.drv'...
```
