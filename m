From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbd: add which to buildInputs
Date: Fri, 14 Sep 2018 13:14:01 +0000
Message-ID: <46635.c421354344@nixpkgs.nixlore.dev>
In-Reply-To: <46635@nixpkgs.nixlore.dev>
References: <46635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46635#issuecomment-421354344
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46635&attempt_id=fab72490-1709-4155-8e57-f14b24235b5e)

Attempted: nbd

Partial log (click to expand)
```
shrinking /nix/store/j2njq4sl95hwh9lq1x0nglp0236w6489-nbd-3.18/sbin/nbd-client
shrinking /nix/store/j2njq4sl95hwh9lq1x0nglp0236w6489-nbd-3.18/bin/nbd-trdump
shrinking /nix/store/j2njq4sl95hwh9lq1x0nglp0236w6489-nbd-3.18/bin/nbd-server
gzipping man pages under /nix/store/j2njq4sl95hwh9lq1x0nglp0236w6489-nbd-3.18/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j2njq4sl95hwh9lq1x0nglp0236w6489-nbd-3.18/bin  /nix/store/j2njq4sl95hwh9lq1x0nglp0236w6489-nbd-3.18/sbin
patching script interpreter paths in /nix/store/j2njq4sl95hwh9lq1x0nglp0236w6489-nbd-3.18
checking for references to /build in /nix/store/j2njq4sl95hwh9lq1x0nglp0236w6489-nbd-3.18...
moving /nix/store/j2njq4sl95hwh9lq1x0nglp0236w6489-nbd-3.18/sbin/* to /nix/store/j2njq4sl95hwh9lq1x0nglp0236w6489-nbd-3.18/bin
/nix/store/j2njq4sl95hwh9lq1x0nglp0236w6489-nbd-3.18
```
