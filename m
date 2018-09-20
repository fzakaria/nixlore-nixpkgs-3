From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: 0.9.54 -> 0.9.56
Date: Thu, 20 Sep 2018 21:44:37 +0000
Message-ID: <47063.c423343786@nixpkgs.nixlore.dev>
In-Reply-To: <47063@nixpkgs.nixlore.dev>
References: <47063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47063#issuecomment-423343786
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47063&attempt_id=28629d35-41dd-492f-a863-b639d15c3deb)

Attempted: firejail

Partial log (click to expand)
```
shrinking /nix/store/rqhv1hhiwffpyqybnwq998vsy8kgx8zh-firejail-0.9.56/lib/firejail/fbuilder
shrinking /nix/store/rqhv1hhiwffpyqybnwq998vsy8kgx8zh-firejail-0.9.56/lib/firejail/fsec-print
shrinking /nix/store/rqhv1hhiwffpyqybnwq998vsy8kgx8zh-firejail-0.9.56/lib/firejail/fldd
shrinking /nix/store/rqhv1hhiwffpyqybnwq998vsy8kgx8zh-firejail-0.9.56/lib/firejail/libtracelog.so
gzipping man pages under /nix/store/rqhv1hhiwffpyqybnwq998vsy8kgx8zh-firejail-0.9.56/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rqhv1hhiwffpyqybnwq998vsy8kgx8zh-firejail-0.9.56/lib  /nix/store/rqhv1hhiwffpyqybnwq998vsy8kgx8zh-firejail-0.9.56/bin
patching script interpreter paths in /nix/store/rqhv1hhiwffpyqybnwq998vsy8kgx8zh-firejail-0.9.56
checking for references to /build in /nix/store/rqhv1hhiwffpyqybnwq998vsy8kgx8zh-firejail-0.9.56...
/nix/store/rqhv1hhiwffpyqybnwq998vsy8kgx8zh-firejail-0.9.56
```
