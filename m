From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: patch `_setxkbmap` completion script
Date: Mon, 17 Sep 2018 23:48:51 +0000
Message-ID: <46152.c422207342@nixpkgs.nixlore.dev>
In-Reply-To: <46152@nixpkgs.nixlore.dev>
References: <46152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46152#issuecomment-422207342
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46152&attempt_id=e4a676b5-6aa4-4baa-b1b7-ceea23ee9f8c)

Attempted: zsh

Partial log (click to expand)
```
shrinking /nix/store/n8rnlymsvsqxg3ll1wpymg6hcza7715l-zsh-5.6.2/lib/zsh/5.6.2/zsh/rlimits.so
shrinking /nix/store/n8rnlymsvsqxg3ll1wpymg6hcza7715l-zsh-5.6.2/bin/zsh
shrinking /nix/store/n8rnlymsvsqxg3ll1wpymg6hcza7715l-zsh-5.6.2/bin/zsh-5.6.2
gzipping man pages under /nix/store/n8rnlymsvsqxg3ll1wpymg6hcza7715l-zsh-5.6.2/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n8rnlymsvsqxg3ll1wpymg6hcza7715l-zsh-5.6.2/lib  /nix/store/n8rnlymsvsqxg3ll1wpymg6hcza7715l-zsh-5.6.2/bin
patching script interpreter paths in /nix/store/n8rnlymsvsqxg3ll1wpymg6hcza7715l-zsh-5.6.2
/nix/store/n8rnlymsvsqxg3ll1wpymg6hcza7715l-zsh-5.6.2/share/zsh/5.6.2/functions/harden: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/n8rnlymsvsqxg3ll1wpymg6hcza7715l-zsh-5.6.2...
/nix/store/n8rnlymsvsqxg3ll1wpymg6hcza7715l-zsh-5.6.2
```
