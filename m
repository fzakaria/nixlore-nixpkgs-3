From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerline-go: 1.10.0 -> 1.11.0
Date: Fri, 11 May 2018 18:50:11 +0000
Message-ID: <40369.c388453573@nixpkgs.nixlore.dev>
In-Reply-To: <40369@nixpkgs.nixlore.dev>
References: <40369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40369#issuecomment-388453573
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40369&attempt_id=bf2fd184-89c9-4ac5-ad77-d365ea9895cd)

Attempted: powerline-go

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/1hp6y5p7vi13nx1a05fzb3n2dyradmqm-powerline-go-1.11.0-bin/bin
patching script interpreter paths in /nix/store/1hp6y5p7vi13nx1a05fzb3n2dyradmqm-powerline-go-1.11.0-bin
checking for references to /build in /nix/store/1hp6y5p7vi13nx1a05fzb3n2dyradmqm-powerline-go-1.11.0-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/5xm8fm3052jxp33zxkn98razf65abb6a-powerline-go-1.11.0
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5xm8fm3052jxp33zxkn98razf65abb6a-powerline-go-1.11.0
/nix/store/5xm8fm3052jxp33zxkn98razf65abb6a-powerline-go-1.11.0/share/go/src/github.com/justjanne/powerline-go/generatePreview.sh: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/5xm8fm3052jxp33zxkn98razf65abb6a-powerline-go-1.11.0...
/nix/store/1hp6y5p7vi13nx1a05fzb3n2dyradmqm-powerline-go-1.11.0-bin
```
