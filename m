From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: patch `_setxkbmap` completion script
Date: Mon, 17 Sep 2018 21:00:34 +0000
Message-ID: <46152.c422169518@nixpkgs.nixlore.dev>
In-Reply-To: <46152@nixpkgs.nixlore.dev>
References: <46152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46152#issuecomment-422169518
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46152&attempt_id=d2e5035e-7347-40bb-9741-e0b76a56a709)

Attempted: zsh

Partial log (click to expand)
```
shrinking /nix/store/v5g4h0h9w10x8pjl95c7nifarl3xq6dc-zsh-5.6.2/lib/zsh/5.6.2/zsh/rlimits.so
shrinking /nix/store/v5g4h0h9w10x8pjl95c7nifarl3xq6dc-zsh-5.6.2/bin/zsh
shrinking /nix/store/v5g4h0h9w10x8pjl95c7nifarl3xq6dc-zsh-5.6.2/bin/zsh-5.6.2
gzipping man pages under /nix/store/v5g4h0h9w10x8pjl95c7nifarl3xq6dc-zsh-5.6.2/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v5g4h0h9w10x8pjl95c7nifarl3xq6dc-zsh-5.6.2/lib  /nix/store/v5g4h0h9w10x8pjl95c7nifarl3xq6dc-zsh-5.6.2/bin
patching script interpreter paths in /nix/store/v5g4h0h9w10x8pjl95c7nifarl3xq6dc-zsh-5.6.2
/nix/store/v5g4h0h9w10x8pjl95c7nifarl3xq6dc-zsh-5.6.2/share/zsh/5.6.2/functions/harden: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/v5g4h0h9w10x8pjl95c7nifarl3xq6dc-zsh-5.6.2...
/nix/store/v5g4h0h9w10x8pjl95c7nifarl3xq6dc-zsh-5.6.2
```
