From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixopsUnstable: 1.6.1pre2622_f10999a -> 1.6.1pre2706_d5ad09c
Date: Sat, 17 Nov 2018 21:37:33 +0000
Message-ID: <50525.c439649429@nixpkgs.nixlore.dev>
In-Reply-To: <50525@nixpkgs.nixlore.dev>
References: <50525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50525#issuecomment-439649429
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50525&attempt_id=451e2d89-602d-43c1-b263-14bc0d53a90b)

Attempted: nixopsUnstable

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1xf3sjsibk1m70hn34m4l1si4xv9x9dk-nixops-1.6.1pre2706_d5ad09c
gzipping man pages under /nix/store/1xf3sjsibk1m70hn34m4l1si4xv9x9dk-nixops-1.6.1pre2706_d5ad09c/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1xf3sjsibk1m70hn34m4l1si4xv9x9dk-nixops-1.6.1pre2706_d5ad09c/lib  /nix/store/1xf3sjsibk1m70hn34m4l1si4xv9x9dk-nixops-1.6.1pre2706_d5ad09c/bin
patching script interpreter paths in /nix/store/1xf3sjsibk1m70hn34m4l1si4xv9x9dk-nixops-1.6.1pre2706_d5ad09c
/nix/store/1xf3sjsibk1m70hn34m4l1si4xv9x9dk-nixops-1.6.1pre2706_d5ad09c/share/nix/nixops/generate-ec2-properties.py: interpreter directive changed from " /usr/bin/env python2" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python2"
checking for references to /build in /nix/store/1xf3sjsibk1m70hn34m4l1si4xv9x9dk-nixops-1.6.1pre2706_d5ad09c...
wrapping `/nix/store/1xf3sjsibk1m70hn34m4l1si4xv9x9dk-nixops-1.6.1pre2706_d5ad09c/bin/.nixops-wrapped'...
/nix/store/1xf3sjsibk1m70hn34m4l1si4xv9x9dk-nixops-1.6.1pre2706_d5ad09c
```
