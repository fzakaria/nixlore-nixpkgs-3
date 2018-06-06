From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: 0.170 -> 0.171
Date: Wed, 06 Jun 2018 13:02:26 +0000
Message-ID: <41574.c395060259@nixpkgs.nixlore.dev>
In-Reply-To: <41574@nixpkgs.nixlore.dev>
References: <41574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41574#issuecomment-395060259
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41574&attempt_id=6f51a7b9-ced7-4c80-93b1-94462cc51674)

Attempted: elfutils

Partial log (click to expand)
```
shrinking /nix/store/8yx0fsifczj1wciiymiaav8w1k4gwngc-elfutils-0.171/bin/eu-strings
shrinking /nix/store/8yx0fsifczj1wciiymiaav8w1k4gwngc-elfutils-0.171/bin/eu-ar
shrinking /nix/store/8yx0fsifczj1wciiymiaav8w1k4gwngc-elfutils-0.171/bin/eu-unstrip
shrinking /nix/store/8yx0fsifczj1wciiymiaav8w1k4gwngc-elfutils-0.171/bin/eu-stack
shrinking /nix/store/8yx0fsifczj1wciiymiaav8w1k4gwngc-elfutils-0.171/bin/eu-elfcompress
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8yx0fsifczj1wciiymiaav8w1k4gwngc-elfutils-0.171/lib  /nix/store/8yx0fsifczj1wciiymiaav8w1k4gwngc-elfutils-0.171/bin
patching script interpreter paths in /nix/store/8yx0fsifczj1wciiymiaav8w1k4gwngc-elfutils-0.171
/nix/store/8yx0fsifczj1wciiymiaav8w1k4gwngc-elfutils-0.171/bin/eu-make-debug-archive: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/8yx0fsifczj1wciiymiaav8w1k4gwngc-elfutils-0.171...
```
