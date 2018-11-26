From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: Disable parallel building
Date: Mon, 26 Nov 2018 21:39:30 +0000
Message-ID: <51082.c441808966@nixpkgs.nixlore.dev>
In-Reply-To: <51082@nixpkgs.nixlore.dev>
References: <51082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51082#issuecomment-441808966
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51082&attempt_id=c38c900b-bc64-44f3-be56-d2d5762e57ea)

Attempted: valgrind

Partial log (click to expand)
```
/nix/store/1wdn511byc3zzqi47v9kyw2zj7ryjc9n-valgrind-3.14.0/bin/callgrind_control: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/qsihc3zr098a4kjvvk8zaawpvpi7yzxk-perl-5.28.0/bin/perl -w"
strip is /nix/store/fsirl1jzjb31850n0zd5navr9ahrf936-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9jgpxdj4n1pw3l21vnzm4ibm49vs3jf4-valgrind-3.14.0-dev/lib
patching script interpreter paths in /nix/store/9jgpxdj4n1pw3l21vnzm4ibm49vs3jf4-valgrind-3.14.0-dev
gzipping man pages under /nix/store/lysd5wbbc27y0x3kxczrw8w0ncafy9mq-valgrind-3.14.0-man/share/man/
strip is /nix/store/fsirl1jzjb31850n0zd5navr9ahrf936-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/lysd5wbbc27y0x3kxczrw8w0ncafy9mq-valgrind-3.14.0-man
strip is /nix/store/fsirl1jzjb31850n0zd5navr9ahrf936-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/smj7mbbwln3asji5f98l171hsgfj1xhn-valgrind-3.14.0-doc
/nix/store/1wdn511byc3zzqi47v9kyw2zj7ryjc9n-valgrind-3.14.0
```
