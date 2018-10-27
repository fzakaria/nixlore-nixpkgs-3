From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighttpd: 1.4.50 -> 1.4.51
Date: Sat, 27 Oct 2018 11:14:53 +0000
Message-ID: <49238.c433611751@nixpkgs.nixlore.dev>
In-Reply-To: <49238@nixpkgs.nixlore.dev>
References: <49238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49238#issuecomment-433611751
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49238&attempt_id=7b0b012c-74ad-49e8-9552-7546cf38c28a)

Attempted: lighttpd

Partial log (click to expand)
```
shrinking /nix/store/r4hndy6zdkkcs1flwb5yk99h95ixc4b9-lighttpd-1.4.51/lib/mod_deflate.so
shrinking /nix/store/r4hndy6zdkkcs1flwb5yk99h95ixc4b9-lighttpd-1.4.51/lib/mod_compress.so
shrinking /nix/store/r4hndy6zdkkcs1flwb5yk99h95ixc4b9-lighttpd-1.4.51/sbin/lighttpd-angel
shrinking /nix/store/r4hndy6zdkkcs1flwb5yk99h95ixc4b9-lighttpd-1.4.51/sbin/lighttpd
gzipping man pages under /nix/store/r4hndy6zdkkcs1flwb5yk99h95ixc4b9-lighttpd-1.4.51/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r4hndy6zdkkcs1flwb5yk99h95ixc4b9-lighttpd-1.4.51/lib  /nix/store/r4hndy6zdkkcs1flwb5yk99h95ixc4b9-lighttpd-1.4.51/sbin
patching script interpreter paths in /nix/store/r4hndy6zdkkcs1flwb5yk99h95ixc4b9-lighttpd-1.4.51
checking for references to /build in /nix/store/r4hndy6zdkkcs1flwb5yk99h95ixc4b9-lighttpd-1.4.51...
moving /nix/store/r4hndy6zdkkcs1flwb5yk99h95ixc4b9-lighttpd-1.4.51/sbin/* to /nix/store/r4hndy6zdkkcs1flwb5yk99h95ixc4b9-lighttpd-1.4.51/bin
```
