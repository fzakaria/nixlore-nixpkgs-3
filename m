From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radeontop: 2016-10-28 -> 2018-03-25
Date: Wed, 28 Mar 2018 21:24:09 +0000
Message-ID: <38018.c377041938@nixpkgs.nixlore.dev>
In-Reply-To: <38018@nixpkgs.nixlore.dev>
References: <38018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38018#issuecomment-377041938
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38018&attempt_id=364bba62-738f-4c0f-bd3e-bfc13f523a6a)

Attempted: radeontop

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/rzmxdz27z33qxz0v7kjc2s2fidbpsld9-radeontop-2018-03-25
shrinking /nix/store/rzmxdz27z33qxz0v7kjc2s2fidbpsld9-radeontop-2018-03-25/sbin/.radeontop-wrapped
shrinking /nix/store/rzmxdz27z33qxz0v7kjc2s2fidbpsld9-radeontop-2018-03-25/lib/libradeontop_xcb.so
gzipping man pages under /nix/store/rzmxdz27z33qxz0v7kjc2s2fidbpsld9-radeontop-2018-03-25/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rzmxdz27z33qxz0v7kjc2s2fidbpsld9-radeontop-2018-03-25/lib  /nix/store/rzmxdz27z33qxz0v7kjc2s2fidbpsld9-radeontop-2018-03-25/sbin
patching script interpreter paths in /nix/store/rzmxdz27z33qxz0v7kjc2s2fidbpsld9-radeontop-2018-03-25
checking for references to /build in /nix/store/rzmxdz27z33qxz0v7kjc2s2fidbpsld9-radeontop-2018-03-25...
moving /nix/store/rzmxdz27z33qxz0v7kjc2s2fidbpsld9-radeontop-2018-03-25/sbin/* to /nix/store/rzmxdz27z33qxz0v7kjc2s2fidbpsld9-radeontop-2018-03-25/bin
/nix/store/rzmxdz27z33qxz0v7kjc2s2fidbpsld9-radeontop-2018-03-25
```
