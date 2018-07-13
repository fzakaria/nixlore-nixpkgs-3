From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talloc: 2.1.13 -> 2.1.14
Date: Fri, 13 Jul 2018 02:01:18 +0000
Message-ID: <43453.c404702997@nixpkgs.nixlore.dev>
In-Reply-To: <43453@nixpkgs.nixlore.dev>
References: <43453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43453#issuecomment-404702997
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43453&attempt_id=022a6994-e783-4dc3-a214-4f7051e760c6)

Attempted: talloc

Partial log (click to expand)
```
shrinking /nix/store/xs4061vzgx3vf8gy07c5di6g1wr7gfk0-talloc-2.1.14/lib/python2.7/site-packages/talloc.so
shrinking /nix/store/xs4061vzgx3vf8gy07c5di6g1wr7gfk0-talloc-2.1.14/lib/libpytalloc-util.so.2.1.14
shrinking /nix/store/xs4061vzgx3vf8gy07c5di6g1wr7gfk0-talloc-2.1.14/lib/libtalloc.so.2.1.14
shrinking /nix/store/xs4061vzgx3vf8gy07c5di6g1wr7gfk0-talloc-2.1.14/lib/libtalloc-compat1-2.1.14.so
gzipping man pages under /nix/store/xs4061vzgx3vf8gy07c5di6g1wr7gfk0-talloc-2.1.14/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xs4061vzgx3vf8gy07c5di6g1wr7gfk0-talloc-2.1.14/lib
patching script interpreter paths in /nix/store/xs4061vzgx3vf8gy07c5di6g1wr7gfk0-talloc-2.1.14
checking for references to /build in /nix/store/xs4061vzgx3vf8gy07c5di6g1wr7gfk0-talloc-2.1.14...
/nix/store/xs4061vzgx3vf8gy07c5di6g1wr7gfk0-talloc-2.1.14
```
