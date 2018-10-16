From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: 2.7 -> 2.8
Date: Tue, 16 Oct 2018 17:10:49 +0000
Message-ID: <48574.c430319205@nixpkgs.nixlore.dev>
In-Reply-To: <48574@nixpkgs.nixlore.dev>
References: <48574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48574#issuecomment-430319205
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48574&attempt_id=5d7d2a52-d0ad-4378-95b7-e1d33f08a0e8)

Attempted: tmux

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-tmux-2.8.drv-0/source'
'/nix/store/xa9rn05f39zmsv5qqz1akyq186y1y7bn-source/completions/tmux' -> '/nix/store/pr5s7q8mijb55lysy2dd0hxj1nr2kwg2-tmux-2.8/share/bash-completion/completions/tmux'
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pr5s7q8mijb55lysy2dd0hxj1nr2kwg2-tmux-2.8/bin
patching script interpreter paths in /nix/store/pr5s7q8mijb55lysy2dd0hxj1nr2kwg2-tmux-2.8
gzipping man pages under /nix/store/ki5vgi1jbw3f8hs04972q0n2wj76672h-tmux-2.8-man/share/man/
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/ki5vgi1jbw3f8hs04972q0n2wj76672h-tmux-2.8-man
/nix/store/pr5s7q8mijb55lysy2dd0hxj1nr2kwg2-tmux-2.8
```
