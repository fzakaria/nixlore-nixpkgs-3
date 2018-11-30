From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix breaking changes to make-derivation
Date: Fri, 30 Nov 2018 00:46:10 +0000
Message-ID: <51183.c443048836@nixpkgs.nixlore.dev>
In-Reply-To: <51183@nixpkgs.nixlore.dev>
References: <51183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51183#issuecomment-443048836
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51183&attempt_id=b68a7188-fd3c-4863-8869-4b690a67bfdd)

Attempted: stdenv, hello, pkgsCross.aarch64-multiplatform.hello

Partial log (click to expand)
```
make[2]: Leaving directory '/build/hello-2.10'
make[1]: Leaving directory '/build/hello-2.10'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c4jvfirsaswrx00231hky59ndzr6idcm-hello-2.10
shrinking /nix/store/c4jvfirsaswrx00231hky59ndzr6idcm-hello-2.10/bin/hello
gzipping man pages under /nix/store/c4jvfirsaswrx00231hky59ndzr6idcm-hello-2.10/share/man/
strip is /nix/store/0z21vv6i3bg0p5k7pf0cg5qzv2psnpr7-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c4jvfirsaswrx00231hky59ndzr6idcm-hello-2.10/bin
patching script interpreter paths in /nix/store/c4jvfirsaswrx00231hky59ndzr6idcm-hello-2.10
checking for references to /build/ in /nix/store/c4jvfirsaswrx00231hky59ndzr6idcm-hello-2.10...
```
