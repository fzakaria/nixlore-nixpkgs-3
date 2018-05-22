From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: 2.6 -> 2.7
Date: Tue, 22 May 2018 18:51:29 +0000
Message-ID: <40935.c391101350@nixpkgs.nixlore.dev>
In-Reply-To: <40935@nixpkgs.nixlore.dev>
References: <40935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40935#issuecomment-391101350
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40935&attempt_id=55ebad34-018c-4b89-866b-0da9bb836a8e)

Attempted: tmux

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-tmux-2.7.drv-0/source'
'/nix/store/xa9rn05f39zmsv5qqz1akyq186y1y7bn-source/completions/tmux' -> '/nix/store/agpw5h0p8x7f0gsh8ahnb9aymvxdz6ws-tmux-2.7/share/bash-completion/completions/tmux'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/agpw5h0p8x7f0gsh8ahnb9aymvxdz6ws-tmux-2.7/bin
patching script interpreter paths in /nix/store/agpw5h0p8x7f0gsh8ahnb9aymvxdz6ws-tmux-2.7
gzipping man pages under /nix/store/qcxh5gcp6dz91n20vj4w21yv3a6h8dgs-tmux-2.7-man/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/qcxh5gcp6dz91n20vj4w21yv3a6h8dgs-tmux-2.7-man
/nix/store/agpw5h0p8x7f0gsh8ahnb9aymvxdz6ws-tmux-2.7
```
