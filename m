From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python34: remove
Date: Sun, 04 Nov 2018 11:10:33 +0000
Message-ID: <49730.c435660607@nixpkgs.nixlore.dev>
In-Reply-To: <49730@nixpkgs.nixlore.dev>
References: <49730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49730#issuecomment-435660607
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49730&attempt_id=83a4b54d-f060-4cf2-8252-d3274f44f619)

Attempted: retroarch

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zpp810aqidrgxx5kb7dancqp2a8p14j1-retroarch-bare-1.7.1
shrinking /nix/store/zpp810aqidrgxx5kb7dancqp2a8p14j1-retroarch-bare-1.7.1/bin/.retroarch-wrapped
gzipping man pages under /nix/store/zpp810aqidrgxx5kb7dancqp2a8p14j1-retroarch-bare-1.7.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zpp810aqidrgxx5kb7dancqp2a8p14j1-retroarch-bare-1.7.1/bin
patching script interpreter paths in /nix/store/zpp810aqidrgxx5kb7dancqp2a8p14j1-retroarch-bare-1.7.1
checking for references to /build in /nix/store/zpp810aqidrgxx5kb7dancqp2a8p14j1-retroarch-bare-1.7.1...
building '/nix/store/b8qrmncabf4pw73j3ymanjhx2vzshhls-retroarch-1.7.1.drv'...
/nix/store/ri7zlxr45ffkg7gk5n8x80cpjjcngk79-retroarch-1.7.1
```
