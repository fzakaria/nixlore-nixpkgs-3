From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: Apply upstream patch for Makefile race in coregrind
Date: Tue, 27 Nov 2018 12:05:40 +0000
Message-ID: <51107.c442035209@nixpkgs.nixlore.dev>
In-Reply-To: <51107@nixpkgs.nixlore.dev>
References: <51107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51107#issuecomment-442035209
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51107&attempt_id=bc569875-e340-44c4-827d-817509ec1bae)

Attempted: valgrind

Partial log (click to expand)
```
/nix/store/8dxrc9gf2i3ax4cvrca93hmbcinvd6mn-valgrind-3.14.0/bin/callgrind_control: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/qsihc3zr098a4kjvvk8zaawpvpi7yzxk-perl-5.28.0/bin/perl -w"
strip is /nix/store/fsirl1jzjb31850n0zd5navr9ahrf936-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1n5gvhg952122al60dxd3rpfd7cs6qbd-valgrind-3.14.0-dev/lib
patching script interpreter paths in /nix/store/1n5gvhg952122al60dxd3rpfd7cs6qbd-valgrind-3.14.0-dev
gzipping man pages under /nix/store/r610sxv1qi6qqa7a196yfsswh1jdmllq-valgrind-3.14.0-man/share/man/
strip is /nix/store/fsirl1jzjb31850n0zd5navr9ahrf936-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/r610sxv1qi6qqa7a196yfsswh1jdmllq-valgrind-3.14.0-man
strip is /nix/store/fsirl1jzjb31850n0zd5navr9ahrf936-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/hd5wxsqp2qzr85g9isypy1fqdsxvm11r-valgrind-3.14.0-doc
/nix/store/8dxrc9gf2i3ax4cvrca93hmbcinvd6mn-valgrind-3.14.0
```
