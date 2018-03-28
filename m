From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radeontop: 2016-10-28 -> 2018-03-25
Date: Wed, 28 Mar 2018 21:24:01 +0000
Message-ID: <38018.c377041899@nixpkgs.nixlore.dev>
In-Reply-To: <38018@nixpkgs.nixlore.dev>
References: <38018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38018#issuecomment-377041899
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38018&attempt_id=4c003d00-2009-42cc-8548-e7c68ba4fdec)

Attempted: radeontop

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/sgsppmay3cygfl4plnfk0zzzwy5510mp-radeontop-2018-03-25
shrinking /nix/store/sgsppmay3cygfl4plnfk0zzzwy5510mp-radeontop-2018-03-25/lib/libradeontop_xcb.so
shrinking /nix/store/sgsppmay3cygfl4plnfk0zzzwy5510mp-radeontop-2018-03-25/sbin/.radeontop-wrapped
gzipping man pages under /nix/store/sgsppmay3cygfl4plnfk0zzzwy5510mp-radeontop-2018-03-25/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sgsppmay3cygfl4plnfk0zzzwy5510mp-radeontop-2018-03-25/lib  /nix/store/sgsppmay3cygfl4plnfk0zzzwy5510mp-radeontop-2018-03-25/sbin
patching script interpreter paths in /nix/store/sgsppmay3cygfl4plnfk0zzzwy5510mp-radeontop-2018-03-25
checking for references to /build in /nix/store/sgsppmay3cygfl4plnfk0zzzwy5510mp-radeontop-2018-03-25...
moving /nix/store/sgsppmay3cygfl4plnfk0zzzwy5510mp-radeontop-2018-03-25/sbin/* to /nix/store/sgsppmay3cygfl4plnfk0zzzwy5510mp-radeontop-2018-03-25/bin
/nix/store/sgsppmay3cygfl4plnfk0zzzwy5510mp-radeontop-2018-03-25
```
