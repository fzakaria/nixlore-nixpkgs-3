From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Adding pkgsStatic: a fully static overlay
Date: Fri, 30 Nov 2018 01:07:46 +0000
Message-ID: <48803.c443053134@nixpkgs.nixlore.dev>
In-Reply-To: <48803@nixpkgs.nixlore.dev>
References: <48803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48803#issuecomment-443053134
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48803&attempt_id=1c9a9666-b3f4-403d-a7f8-980dc30aac03)

Attempted: pkgsStatic.hello

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r1vx8ig6iq8amvx9kpzgrwwsywv87p6m-hello-2.10-x86_64-unknown-linux-musl
shrinking /nix/store/r1vx8ig6iq8amvx9kpzgrwwsywv87p6m-hello-2.10-x86_64-unknown-linux-musl/bin/hello
cannot find section .dynamic
gzipping man pages under /nix/store/r1vx8ig6iq8amvx9kpzgrwwsywv87p6m-hello-2.10-x86_64-unknown-linux-musl/share/man/
x86_64-unknown-linux-musl-strip is /nix/store/bm50cndgf2wh9v9vn4z9b5i73ydj5aan-x86_64-unknown-linux-musl-binutils-2.30/bin/x86_64-unknown-linux-musl-strip
stripping (with command x86_64-unknown-linux-musl-strip and flags -S) in /nix/store/r1vx8ig6iq8amvx9kpzgrwwsywv87p6m-hello-2.10-x86_64-unknown-linux-musl/lib  /nix/store/r1vx8ig6iq8amvx9kpzgrwwsywv87p6m-hello-2.10-x86_64-unknown-linux-musl/bin
patching script interpreter paths in /nix/store/r1vx8ig6iq8amvx9kpzgrwwsywv87p6m-hello-2.10-x86_64-unknown-linux-musl
checking for references to /build in /nix/store/r1vx8ig6iq8amvx9kpzgrwwsywv87p6m-hello-2.10-x86_64-unknown-linux-musl...
cannot find section .dynamic
```
