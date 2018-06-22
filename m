From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass: override GOPASS_CONFIG to fix completion generation
Date: Fri, 22 Jun 2018 21:49:34 +0000
Message-ID: <42400.c399591928@nixpkgs.nixlore.dev>
In-Reply-To: <42400@nixpkgs.nixlore.dev>
References: <42400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42400#issuecomment-399591928
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42400&attempt_id=d0c97ee4-021e-470a-a1f9-b78e1a436171)

Attempted: gopass

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/9ljzvng6pi0nk6sdbb5ziv605vm0xwp9-gopass-1.8.1-bin/bin
patching script interpreter paths in /nix/store/9ljzvng6pi0nk6sdbb5ziv605vm0xwp9-gopass-1.8.1-bin
checking for references to /build in /nix/store/9ljzvng6pi0nk6sdbb5ziv605vm0xwp9-gopass-1.8.1-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/wjay807sci0rx08w1jlksnbbv5ag5si5-gopass-1.8.1
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/wjay807sci0rx08w1jlksnbbv5ag5si5-gopass-1.8.1
/nix/store/wjay807sci0rx08w1jlksnbbv5ag5si5-gopass-1.8.1/share/go/src/github.com/gopasspw/gopass/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash"
/nix/store/wjay807sci0rx08w1jlksnbbv5ag5si5-gopass-1.8.1/share/go/src/github.com/gopasspw/gopass/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/wjay807sci0rx08w1jlksnbbv5ag5si5-gopass-1.8.1...
/nix/store/9ljzvng6pi0nk6sdbb5ziv605vm0xwp9-gopass-1.8.1-bin
```
