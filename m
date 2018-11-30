From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Adding pkgsStatic: a fully static overlay
Date: Fri, 30 Nov 2018 01:16:32 +0000
Message-ID: <48803.c443054845@nixpkgs.nixlore.dev>
In-Reply-To: <48803@nixpkgs.nixlore.dev>
References: <48803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48803#issuecomment-443054845
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48803&attempt_id=6d0164e2-f051-496e-9621-e65e7b341dca)

Attempted: pkgsStatic.hello

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jgg01p587s3713mlqq3z016visnmsa0a-hello-2.10-aarch64-unknown-linux-musl
shrinking /nix/store/jgg01p587s3713mlqq3z016visnmsa0a-hello-2.10-aarch64-unknown-linux-musl/bin/hello
cannot find section .dynamic
gzipping man pages under /nix/store/jgg01p587s3713mlqq3z016visnmsa0a-hello-2.10-aarch64-unknown-linux-musl/share/man/
aarch64-unknown-linux-musl-strip is /nix/store/4vsgprn279kdpncvfdc4bgzaqc1k3csj-aarch64-unknown-linux-musl-binutils-2.30/bin/aarch64-unknown-linux-musl-strip
stripping (with command aarch64-unknown-linux-musl-strip and flags -S) in /nix/store/jgg01p587s3713mlqq3z016visnmsa0a-hello-2.10-aarch64-unknown-linux-musl/lib  /nix/store/jgg01p587s3713mlqq3z016visnmsa0a-hello-2.10-aarch64-unknown-linux-musl/bin
patching script interpreter paths in /nix/store/jgg01p587s3713mlqq3z016visnmsa0a-hello-2.10-aarch64-unknown-linux-musl
checking for references to /build in /nix/store/jgg01p587s3713mlqq3z016visnmsa0a-hello-2.10-aarch64-unknown-linux-musl...
cannot find section .dynamic
```
