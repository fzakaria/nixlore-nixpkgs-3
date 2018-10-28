From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tmux: fix tmux sha256 hash
Date: Sun, 28 Oct 2018 10:09:23 +0000
Message-ID: <49327.c433691792@nixpkgs.nixlore.dev>
In-Reply-To: <49327@nixpkgs.nixlore.dev>
References: <49327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49327#issuecomment-433691792
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49327&attempt_id=30bb6b09-92cf-483a-96de-28b20455255f)

Attempted: tmux

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-tmux-2.8.drv-0/source'
'/nix/store/xa9rn05f39zmsv5qqz1akyq186y1y7bn-source/completions/tmux' -> '/nix/store/a0ndkabrbwwwgfgncxxjx9gm6sidyfpp-tmux-2.8/share/bash-completion/completions/tmux'
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/a0ndkabrbwwwgfgncxxjx9gm6sidyfpp-tmux-2.8/bin
patching script interpreter paths in /nix/store/a0ndkabrbwwwgfgncxxjx9gm6sidyfpp-tmux-2.8
gzipping man pages under /nix/store/jzdbg3wbcyrrfqng9ghwd2wg3x77cgv6-tmux-2.8-man/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/jzdbg3wbcyrrfqng9ghwd2wg3x77cgv6-tmux-2.8-man
/nix/store/a0ndkabrbwwwgfgncxxjx9gm6sidyfpp-tmux-2.8
```
