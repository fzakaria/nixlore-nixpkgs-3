From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeswitch: 1.6.19 -> 1.6.20
Date: Sat, 31 Mar 2018 17:39:57 +0000
Message-ID: <38239.c377710281@nixpkgs.nixlore.dev>
In-Reply-To: <38239@nixpkgs.nixlore.dev>
References: <38239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38239#issuecomment-377710281
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38239&attempt_id=1efe5a07-194b-4826-a0e2-39a92171d38d)

Attempted: freeswitch

Partial log (click to expand)
```
shrinking /nix/store/l4s511s11hp68d9nask5izbjp46d38a6-freeswitch-1.6.20/bin/fs_ivrd
shrinking /nix/store/l4s511s11hp68d9nask5izbjp46d38a6-freeswitch-1.6.20/bin/tone2wav
shrinking /nix/store/l4s511s11hp68d9nask5izbjp46d38a6-freeswitch-1.6.20/bin/fs_encode
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l4s511s11hp68d9nask5izbjp46d38a6-freeswitch-1.6.20/lib  /nix/store/l4s511s11hp68d9nask5izbjp46d38a6-freeswitch-1.6.20/bin
patching script interpreter paths in /nix/store/l4s511s11hp68d9nask5izbjp46d38a6-freeswitch-1.6.20
/nix/store/l4s511s11hp68d9nask5izbjp46d38a6-freeswitch-1.6.20/bin/gentls_cert: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/l4s511s11hp68d9nask5izbjp46d38a6-freeswitch-1.6.20/bin/fsxs: interpreter directive changed from "/usr/bin/perl" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/l4s511s11hp68d9nask5izbjp46d38a6-freeswitch-1.6.20...
/nix/store/l4s511s11hp68d9nask5izbjp46d38a6-freeswitch-1.6.20
```
