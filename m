From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neofetch: 4.0.0 -> 4.0.2
Date: Sun, 20 May 2018 23:20:49 +0000
Message-ID: <40847.c390520648@nixpkgs.nixlore.dev>
In-Reply-To: <40847@nixpkgs.nixlore.dev>
References: <40847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40847#issuecomment-390520648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40847&attempt_id=13dcba26-c5f8-4b0e-ac67-913777c2c268)

Attempted: neofetch

Partial log (click to expand)
```
no configure script, doing nothing
installing
install flags: install PREFIX=\$\(out\) SYSCONFDIR=\$\(out\)/etc
post-installation fixup
gzipping man pages under /nix/store/h35wlc63bphskknjgac3gbbn46vwhfv7-neofetch-4.0.2/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/h35wlc63bphskknjgac3gbbn46vwhfv7-neofetch-4.0.2/bin
patching script interpreter paths in /nix/store/h35wlc63bphskknjgac3gbbn46vwhfv7-neofetch-4.0.2
/nix/store/h35wlc63bphskknjgac3gbbn46vwhfv7-neofetch-4.0.2/bin/neofetch: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/h35wlc63bphskknjgac3gbbn46vwhfv7-neofetch-4.0.2
```
