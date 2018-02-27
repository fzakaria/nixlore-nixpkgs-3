From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libedit: 20160903-3.1 -> 20170329-3.1
Date: Tue, 27 Feb 2018 05:57:08 +0000
Message-ID: <35763.c368756656@nixpkgs.nixlore.dev>
In-Reply-To: <35763@nixpkgs.nixlore.dev>
References: <35763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35763#issuecomment-368756656
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35763&attempt_id=4f479c71-9bec-4c33-82cb-0548cbb614c5)

Partial log (click to expand)
```
post-installation fixup
Patching '/nix/store/3wn1i89nq50y21dqr4apjc8ljyhcjzy9-libedit-20170329-3.1-dev/lib/pkgconfig/libedit.pc' includedir to output /nix/store/3wn1i89nq50y21dqr4apjc8ljyhcjzy9-libedit-20170329-3.1-dev
gzipping man pages under /nix/store/z3xn0gvr95503qiz3zqdkmizqzdy045x-libedit-20170329-3.1/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/z3xn0gvr95503qiz3zqdkmizqzdy045x-libedit-20170329-3.1/lib
patching script interpreter paths in /nix/store/z3xn0gvr95503qiz3zqdkmizqzdy045x-libedit-20170329-3.1
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3wn1i89nq50y21dqr4apjc8ljyhcjzy9-libedit-20170329-3.1-dev/lib
patching script interpreter paths in /nix/store/3wn1i89nq50y21dqr4apjc8ljyhcjzy9-libedit-20170329-3.1-dev
/nix/store/z3xn0gvr95503qiz3zqdkmizqzdy045x-libedit-20170329-3.1
```
