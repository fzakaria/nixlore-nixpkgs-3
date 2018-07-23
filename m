From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt: 1.9.4 -> 1.10.1
Date: Mon, 23 Jul 2018 19:53:30 +0000
Message-ID: <44026.c407180241@nixpkgs.nixlore.dev>
In-Reply-To: <44026@nixpkgs.nixlore.dev>
References: <44026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44026#issuecomment-407180241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44026&attempt_id=b3a111fd-6723-4697-a85f-c4967340ba59)

Attempted: mutt

Partial log (click to expand)
```
shrinking /nix/store/pyidisb8yl4589yl1v15grqfys2dq4pf-mutt-1.10.1/bin/pgpring
shrinking /nix/store/pyidisb8yl4589yl1v15grqfys2dq4pf-mutt-1.10.1/bin/pgpewrap
gzipping man pages under /nix/store/pyidisb8yl4589yl1v15grqfys2dq4pf-mutt-1.10.1/share/man/
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pyidisb8yl4589yl1v15grqfys2dq4pf-mutt-1.10.1/bin
patching script interpreter paths in /nix/store/pyidisb8yl4589yl1v15grqfys2dq4pf-mutt-1.10.1
/nix/store/pyidisb8yl4589yl1v15grqfys2dq4pf-mutt-1.10.1/bin/flea: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/pyidisb8yl4589yl1v15grqfys2dq4pf-mutt-1.10.1/bin/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/l6qc2aa8vf6sxpmi7cw28nrihhmmmvp5-perl-5.24.3/bin/perl -w"
/nix/store/pyidisb8yl4589yl1v15grqfys2dq4pf-mutt-1.10.1/bin/muttbug: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/pyidisb8yl4589yl1v15grqfys2dq4pf-mutt-1.10.1...
```
