From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prooftree: cleaning
Date: Wed, 10 Oct 2018 18:14:26 +0000
Message-ID: <48168.c428675903@nixpkgs.nixlore.dev>
In-Reply-To: <48168@nixpkgs.nixlore.dev>
References: <48168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48168#issuecomment-428675903
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48168&attempt_id=bb2f41e5-6283-4765-8783-14cef041e3ed)

Attempted: prooftree

Partial log (click to expand)
```
mkdir -p /nix/store/5nwd79k5jbili3150ph9dnggsz466lwi-prooftree-0.13/bin
cp prooftree /nix/store/5nwd79k5jbili3150ph9dnggsz466lwi-prooftree-0.13/bin
mkdir -p /nix/store/5nwd79k5jbili3150ph9dnggsz466lwi-prooftree-0.13/share/man/man1
cp prooftree.1 /nix/store/5nwd79k5jbili3150ph9dnggsz466lwi-prooftree-0.13/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/5nwd79k5jbili3150ph9dnggsz466lwi-prooftree-0.13/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5nwd79k5jbili3150ph9dnggsz466lwi-prooftree-0.13/bin
patching script interpreter paths in /nix/store/5nwd79k5jbili3150ph9dnggsz466lwi-prooftree-0.13
/nix/store/5nwd79k5jbili3150ph9dnggsz466lwi-prooftree-0.13
```
