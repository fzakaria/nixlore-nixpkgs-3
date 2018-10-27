From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matio: 1.5.12 -> 1.5.13
Date: Sat, 27 Oct 2018 13:49:26 +0000
Message-ID: <49263.c433621930@nixpkgs.nixlore.dev>
In-Reply-To: <49263@nixpkgs.nixlore.dev>
References: <49263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49263#issuecomment-433621930
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49263&attempt_id=d5dbef7d-42ed-441c-90b3-2c356b6f1975)

Attempted: matio

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s5r55yvm739lwsxdfcbs15gc2r4r4sn6-matio-1.5.13
shrinking /nix/store/s5r55yvm739lwsxdfcbs15gc2r4r4sn6-matio-1.5.13/bin/matdump
shrinking /nix/store/s5r55yvm739lwsxdfcbs15gc2r4r4sn6-matio-1.5.13/lib/libmatio.so.4.4.2
gzipping man pages under /nix/store/s5r55yvm739lwsxdfcbs15gc2r4r4sn6-matio-1.5.13/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s5r55yvm739lwsxdfcbs15gc2r4r4sn6-matio-1.5.13/lib  /nix/store/s5r55yvm739lwsxdfcbs15gc2r4r4sn6-matio-1.5.13/bin
patching script interpreter paths in /nix/store/s5r55yvm739lwsxdfcbs15gc2r4r4sn6-matio-1.5.13
checking for references to /build in /nix/store/s5r55yvm739lwsxdfcbs15gc2r4r4sn6-matio-1.5.13...
/nix/store/s5r55yvm739lwsxdfcbs15gc2r4r4sn6-matio-1.5.13
```
