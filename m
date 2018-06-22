From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass: override GOPASS_CONFIG to fix completion generation
Date: Fri, 22 Jun 2018 21:56:52 +0000
Message-ID: <42400.c399593332@nixpkgs.nixlore.dev>
In-Reply-To: <42400@nixpkgs.nixlore.dev>
References: <42400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42400#issuecomment-399593332
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42400&attempt_id=62361b1a-a54c-42a5-8deb-2dcb3acfd5f3)

Attempted: gopass

Partial log (click to expand)
```
/private/tmp/nix-build-gopass-1.8.1.drv-0
post-installation fixup
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/p6xabs0r1fnryaxjnlr7ni1razg0c9qy-gopass-1.8.1-bin/bin
patching script interpreter paths in /nix/store/p6xabs0r1fnryaxjnlr7ni1razg0c9qy-gopass-1.8.1-bin
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/br9hk8hrhz75vv94dbgaknw7zs0r6i7z-gopass-1.8.1
/nix/store/br9hk8hrhz75vv94dbgaknw7zs0r6i7z-gopass-1.8.1/share/go/src/github.com/gopasspw/gopass/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/bash"
/nix/store/br9hk8hrhz75vv94dbgaknw7zs0r6i7z-gopass-1.8.1/share/go/src/github.com/gopasspw/gopass/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/bash"
/nix/store/p6xabs0r1fnryaxjnlr7ni1razg0c9qy-gopass-1.8.1-bin
```
