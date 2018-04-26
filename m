From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Thu, 26 Apr 2018 18:11:04 +0000
Message-ID: <39464.c384737247@nixpkgs.nixlore.dev>
In-Reply-To: <39464@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#issuecomment-384737247
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39464&attempt_id=00c8f3b8-5a21-4be3-a0de-cd4bc185c226)

Attempted: hello

Partial log (click to expand)
```
make[1]: Leaving directory '/build/hello-2.10'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dq8mgw310ysassv8h94gd4jfsd0yj01c-hello-2.10
shrinking /nix/store/dq8mgw310ysassv8h94gd4jfsd0yj01c-hello-2.10/bin/hello
gzipping man pages under /nix/store/dq8mgw310ysassv8h94gd4jfsd0yj01c-hello-2.10/share/man/
strip is /nix/store/6b33m5sgzbcj4rbsk2iipd4np13a2wml-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dq8mgw310ysassv8h94gd4jfsd0yj01c-hello-2.10/bin
patching script interpreter paths in /nix/store/dq8mgw310ysassv8h94gd4jfsd0yj01c-hello-2.10
checking for references to /build in /nix/store/dq8mgw310ysassv8h94gd4jfsd0yj01c-hello-2.10...
/nix/store/dq8mgw310ysassv8h94gd4jfsd0yj01c-hello-2.10
```
