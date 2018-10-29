From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Adding pkgsStatic: a fully static overlay
Date: Mon, 29 Oct 2018 19:43:48 +0000
Message-ID: <48803.c434051835@nixpkgs.nixlore.dev>
In-Reply-To: <48803@nixpkgs.nixlore.dev>
References: <48803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48803#issuecomment-434051835
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48803&attempt_id=056cbbd8-6ec9-4d2f-9c13-6cd5812f8505)

Attempted: pkgsStatic.hello

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2zxr3jgljngkcmv3dkxcja3698pjrx1s-hello-2.10-aarch64-unknown-linux-musl
shrinking /nix/store/2zxr3jgljngkcmv3dkxcja3698pjrx1s-hello-2.10-aarch64-unknown-linux-musl/bin/hello
cannot find section .dynamic
gzipping man pages under /nix/store/2zxr3jgljngkcmv3dkxcja3698pjrx1s-hello-2.10-aarch64-unknown-linux-musl/share/man/
aarch64-unknown-linux-musl-strip is /nix/store/bqvzvb5b9c7rl4k5zara50gwnm5mmasr-aarch64-unknown-linux-musl-binutils-2.30/bin/aarch64-unknown-linux-musl-strip
stripping (with command aarch64-unknown-linux-musl-strip and flags -S) in /nix/store/2zxr3jgljngkcmv3dkxcja3698pjrx1s-hello-2.10-aarch64-unknown-linux-musl/lib  /nix/store/2zxr3jgljngkcmv3dkxcja3698pjrx1s-hello-2.10-aarch64-unknown-linux-musl/bin
patching script interpreter paths in /nix/store/2zxr3jgljngkcmv3dkxcja3698pjrx1s-hello-2.10-aarch64-unknown-linux-musl
checking for references to /build in /nix/store/2zxr3jgljngkcmv3dkxcja3698pjrx1s-hello-2.10-aarch64-unknown-linux-musl...
cannot find section .dynamic
```
