From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cypari2: 1.1.4 -> 1.2.1
Date: Fri, 13 Jul 2018 21:54:08 +0000
Message-ID: <43496.c404963645@nixpkgs.nixlore.dev>
In-Reply-To: <43496@nixpkgs.nixlore.dev>
References: <43496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43496#issuecomment-404963645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43496&attempt_id=8dbb0c16-6315-40e0-a541-00abb2bf962d)

Attempted: sage.lib

The following builds were skipped because they don't evaluate on aarch64-linux: cypari2

Partial log (click to expand)
```
shrinking /nix/store/rryvipnvw1rl0izwydj84jnjm179l87p-python2.7-sagelib-8.2/lib/python2.7/site-packages/sage/misc/session.so
shrinking /nix/store/rryvipnvw1rl0izwydj84jnjm179l87p-python2.7-sagelib-8.2/lib/python2.7/site-packages/sage/misc/parser.so
shrinking /nix/store/rryvipnvw1rl0izwydj84jnjm179l87p-python2.7-sagelib-8.2/lib/python2.7/site-packages/sage/misc/c3_controlled.so
shrinking /nix/store/rryvipnvw1rl0izwydj84jnjm179l87p-python2.7-sagelib-8.2/lib/python2.7/site-packages/sage/misc/cachefunc.so
shrinking /nix/store/rryvipnvw1rl0izwydj84jnjm179l87p-python2.7-sagelib-8.2/lib/python2.7/site-packages/sage/probability/probability_distribution.so
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rryvipnvw1rl0izwydj84jnjm179l87p-python2.7-sagelib-8.2/lib
patching script interpreter paths in /nix/store/rryvipnvw1rl0izwydj84jnjm179l87p-python2.7-sagelib-8.2
checking for references to /build in /nix/store/rryvipnvw1rl0izwydj84jnjm179l87p-python2.7-sagelib-8.2...
/nix/store/rryvipnvw1rl0izwydj84jnjm179l87p-python2.7-sagelib-8.2
```
