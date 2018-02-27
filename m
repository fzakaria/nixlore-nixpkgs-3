From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass: 1.6.7 -> 1.6.11
Date: Tue, 27 Feb 2018 16:47:30 +0000
Message-ID: <35845.c368944654@nixpkgs.nixlore.dev>
In-Reply-To: <35845@nixpkgs.nixlore.dev>
References: <35845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35845#issuecomment-368944654
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35845&attempt_id=27065a92-2f82-42e1-adde-3de9bffb6e8b)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/qx77iaw7hxq7vpznfdsxqffqn833swxq-gopass-1.6.11-bin
checking for references to /tmp/nix-build-gopass-1.6.11.drv-0 in /nix/store/qx77iaw7hxq7vpznfdsxqffqn833swxq-gopass-1.6.11-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/63mb06b138r3kmk144xljwr0lx273qlx-gopass-1.6.11
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/63mb06b138r3kmk144xljwr0lx273qlx-gopass-1.6.11
/nix/store/63mb06b138r3kmk144xljwr0lx273qlx-gopass-1.6.11/share/go/src/github.com/justwatchcom/gopass/vendor/github.com/gdamore/tcell/terminfo/mkdatabase.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/63mb06b138r3kmk144xljwr0lx273qlx-gopass-1.6.11/share/go/src/github.com/justwatchcom/gopass/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/63mb06b138r3kmk144xljwr0lx273qlx-gopass-1.6.11/share/go/src/github.com/justwatchcom/gopass/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-gopass-1.6.11.drv-0 in /nix/store/63mb06b138r3kmk144xljwr0lx273qlx-gopass-1.6.11...
/nix/store/qx77iaw7hxq7vpznfdsxqffqn833swxq-gopass-1.6.11-bin
```
