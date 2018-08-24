From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamlib: 3.2 -> 3.3
Date: Fri, 24 Aug 2018 12:10:44 +0000
Message-ID: <45577.c415740481@nixpkgs.nixlore.dev>
In-Reply-To: <45577@nixpkgs.nixlore.dev>
References: <45577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45577#issuecomment-415740481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45577&attempt_id=4c916c35-45b1-4644-8ad6-3d24e2274915)

Attempted: hamlib

Partial log (click to expand)
```
shrinking /nix/store/sdfh1n10mwf9yzil12lsvfa0yhypj7jf-hamlib-3.3/lib/python2.7/site-packages/_Hamlib.so
shrinking /nix/store/sdfh1n10mwf9yzil12lsvfa0yhypj7jf-hamlib-3.3/lib/perl5/site_perl/5.28.0/aarch64-linux-thread-multi/auto/Hamlib/Hamlib.so
shrinking /nix/store/sdfh1n10mwf9yzil12lsvfa0yhypj7jf-hamlib-3.3/lib/libhamlib++.so.2.1.3
shrinking /nix/store/sdfh1n10mwf9yzil12lsvfa0yhypj7jf-hamlib-3.3/lib/libhamlib.so.2.1.3
gzipping man pages under /nix/store/sdfh1n10mwf9yzil12lsvfa0yhypj7jf-hamlib-3.3/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sdfh1n10mwf9yzil12lsvfa0yhypj7jf-hamlib-3.3/lib  /nix/store/sdfh1n10mwf9yzil12lsvfa0yhypj7jf-hamlib-3.3/bin
patching script interpreter paths in /nix/store/sdfh1n10mwf9yzil12lsvfa0yhypj7jf-hamlib-3.3
checking for references to /build in /nix/store/sdfh1n10mwf9yzil12lsvfa0yhypj7jf-hamlib-3.3...
/nix/store/sdfh1n10mwf9yzil12lsvfa0yhypj7jf-hamlib-3.3
```
