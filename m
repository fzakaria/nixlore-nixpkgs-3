From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamlib: 1.2.15.3 -> 3.2
Date: Fri, 06 Apr 2018 21:30:57 +0000
Message-ID: <38529.c379387462@nixpkgs.nixlore.dev>
In-Reply-To: <38529@nixpkgs.nixlore.dev>
References: <38529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38529#issuecomment-379387462
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38529&attempt_id=16739c03-7bc8-4ef5-86e4-f6fe885abbad)

Attempted: hamlib

Partial log (click to expand)
```
shrinking /nix/store/6rcf93kh1fy64xapi5xjvn65x87vbrin-hamlib-3.2/lib/python2.7/site-packages/_Hamlib.so
shrinking /nix/store/6rcf93kh1fy64xapi5xjvn65x87vbrin-hamlib-3.2/lib/perl5/site_perl/5.24.3/aarch64-linux-thread-multi/auto/Hamlib/Hamlib.so
shrinking /nix/store/6rcf93kh1fy64xapi5xjvn65x87vbrin-hamlib-3.2/lib/libhamlib++.so.2.1.2
shrinking /nix/store/6rcf93kh1fy64xapi5xjvn65x87vbrin-hamlib-3.2/lib/libhamlib.so.2.1.2
gzipping man pages under /nix/store/6rcf93kh1fy64xapi5xjvn65x87vbrin-hamlib-3.2/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6rcf93kh1fy64xapi5xjvn65x87vbrin-hamlib-3.2/lib  /nix/store/6rcf93kh1fy64xapi5xjvn65x87vbrin-hamlib-3.2/bin
patching script interpreter paths in /nix/store/6rcf93kh1fy64xapi5xjvn65x87vbrin-hamlib-3.2
checking for references to /build in /nix/store/6rcf93kh1fy64xapi5xjvn65x87vbrin-hamlib-3.2...
/nix/store/6rcf93kh1fy64xapi5xjvn65x87vbrin-hamlib-3.2
```
