From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpg123: 1.25.8 -> 1.25.10
Date: Fri, 09 Mar 2018 16:16:53 +0000
Message-ID: <36623.c371859802@nixpkgs.nixlore.dev>
In-Reply-To: <36623@nixpkgs.nixlore.dev>
References: <36623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36623#issuecomment-371859802
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36623&attempt_id=24f5d3dc-7ff6-4c4d-90c0-66e02133b1ca)

Partial log (click to expand)
```
shrinking /nix/store/7288bsw5kh2c186j5sg684dzi721wqkj-mpg123-1.25.10/lib/mpg123/output_alsa.so
shrinking /nix/store/7288bsw5kh2c186j5sg684dzi721wqkj-mpg123-1.25.10/lib/mpg123/output_oss.so
shrinking /nix/store/7288bsw5kh2c186j5sg684dzi721wqkj-mpg123-1.25.10/lib/mpg123/output_dummy.so
shrinking /nix/store/7288bsw5kh2c186j5sg684dzi721wqkj-mpg123-1.25.10/lib/libout123.so.0.2.2
gzipping man pages under /nix/store/7288bsw5kh2c186j5sg684dzi721wqkj-mpg123-1.25.10/share/man/
strip is /nix/store/y2z2g4n8dsv0isjq36cjn9ldp8h9z3gs-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7288bsw5kh2c186j5sg684dzi721wqkj-mpg123-1.25.10/lib  /nix/store/7288bsw5kh2c186j5sg684dzi721wqkj-mpg123-1.25.10/bin 
patching script interpreter paths in /nix/store/7288bsw5kh2c186j5sg684dzi721wqkj-mpg123-1.25.10
checking for references to /tmp/nix-build-mpg123-1.25.10.drv-0 in /nix/store/7288bsw5kh2c186j5sg684dzi721wqkj-mpg123-1.25.10...
/nix/store/7288bsw5kh2c186j5sg684dzi721wqkj-mpg123-1.25.10
```
