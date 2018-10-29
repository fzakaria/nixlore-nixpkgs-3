From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Adding pkgsStatic: a fully static overlay
Date: Mon, 29 Oct 2018 19:44:14 +0000
Message-ID: <48803.c434051974@nixpkgs.nixlore.dev>
In-Reply-To: <48803@nixpkgs.nixlore.dev>
References: <48803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48803#issuecomment-434051974
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48803&attempt_id=7931f25b-3c6e-4c9f-af03-38637ef4f0ec)

Attempted: pkgsStatic.hello

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7fmc0g5wkc3z0rxrr36fag5hgg5bmry5-hello-2.10-x86_64-unknown-linux-musl
shrinking /nix/store/7fmc0g5wkc3z0rxrr36fag5hgg5bmry5-hello-2.10-x86_64-unknown-linux-musl/bin/hello
cannot find section .dynamic
gzipping man pages under /nix/store/7fmc0g5wkc3z0rxrr36fag5hgg5bmry5-hello-2.10-x86_64-unknown-linux-musl/share/man/
x86_64-unknown-linux-musl-strip is /nix/store/ygcd42hl4maam2h96svkay90p20070ij-x86_64-unknown-linux-musl-binutils-2.30/bin/x86_64-unknown-linux-musl-strip
stripping (with command x86_64-unknown-linux-musl-strip and flags -S) in /nix/store/7fmc0g5wkc3z0rxrr36fag5hgg5bmry5-hello-2.10-x86_64-unknown-linux-musl/lib  /nix/store/7fmc0g5wkc3z0rxrr36fag5hgg5bmry5-hello-2.10-x86_64-unknown-linux-musl/bin
patching script interpreter paths in /nix/store/7fmc0g5wkc3z0rxrr36fag5hgg5bmry5-hello-2.10-x86_64-unknown-linux-musl
checking for references to /build in /nix/store/7fmc0g5wkc3z0rxrr36fag5hgg5bmry5-hello-2.10-x86_64-unknown-linux-musl...
cannot find section .dynamic
```
